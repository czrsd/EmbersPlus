param(
    [string]$BundleRoot = "",
    [string]$TargetPath = ""
)

$ErrorActionPreference = "Stop"

try {
    $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
    if ([string]::IsNullOrWhiteSpace($BundleRoot)) {
        $BundleRoot = Split-Path -Parent $scriptDir
    }
    . (Join-Path $scriptDir "common.ps1")

    $bundleRootNorm = Normalize-Path $BundleRoot

    $selectedTarget = $null
    if ($TargetPath -and (Test-ValidEmbersRoot $TargetPath)) {
        $selectedTarget = Normalize-Path $TargetPath
    } else {
        $saved = Get-SavedEmbersPath
        if ($saved) {
            $selectedTarget = $saved
        } else {
            $found = @(Find-EmbersInstallations -ExcludeRoot $bundleRootNorm)

            if ($found.Count -eq 0) {
                $ans = Show-Alert -Icon Warning -Buttons YesNo -Title "EmbersPlus - Embers Not Found" -Message (
                    "Could not automatically find your Embers installation folder.`n`n" +
                    "Would you like to browse and select it manually?"
                )
                if ($ans -ne [System.Windows.Forms.DialogResult]::Yes) {
                    exit 0
                }
                $picked = Show-BrowseFolderDialog
                if (-not $picked) { exit 0 }
                if (-not (Test-ValidEmbersRoot $picked)) {
                    Show-Alert -Icon Error -Title "EmbersPlus - Invalid Folder" -Message (
                        "The selected folder does not appear to be a valid Embers installation:`n$picked`n`n" +
                        "Please select the main folder containing Embers.exe and Embers\Binaries\Win64\."
                    ) | Out-Null
                    exit 1
                }
                $selectedTarget = $picked
            } elseif ($found.Count -eq 1) {
                $selectedTarget = $found[0]
            } else {
                $picked = Show-FolderSelectionDialog -Paths $found -Prompt (
                    "Multiple Embers installations were found on your PC.`nPlease choose which one to uninstall EmbersPlus from:"
                )
                if (-not $picked) { exit 0 }
                if (-not (Test-ValidEmbersRoot $picked)) {
                    Show-Alert -Icon Error -Title "EmbersPlus - Invalid Folder" -Message (
                        "The selected folder does not appear to be a valid Embers installation:`n$picked"
                    ) | Out-Null
                    exit 1
                }
                $selectedTarget = $picked
            }
        }
    }

    $destBin = Join-Path $selectedTarget "Embers\Binaries\Win64"
    $dwmapi = Join-Path $destBin "dwmapi.dll"
    $ue4ssDir = Join-Path $destBin "ue4ss"

    $hasDwmapi = Test-Path -LiteralPath $dwmapi -PathType Leaf
    $hasUe4ss = Test-Path -LiteralPath $ue4ssDir -PathType Container

    if (-not $hasDwmapi -and -not $hasUe4ss) {
        # Clear stale saved path if the folder no longer has the mod
        try {
            if (Test-Path -LiteralPath $script:ConfigFile -PathType Leaf) {
                Remove-Item -LiteralPath $script:ConfigDir -Recurse -Force -ErrorAction SilentlyContinue
            }
        } catch {}
        Show-Alert -Icon Information -Title "EmbersPlus - Nothing to Uninstall" -Message (
            "EmbersPlus does not appear to be installed in:`n$selectedTarget`n`n" +
            "Neither dwmapi.dll nor the ue4ss\ folder was found."
        ) | Out-Null
        exit 0
    }

    # Skip a second confirmation when re-launched elevated for this target
    if (-not $TargetPath) {
        $items = @()
        if ($hasDwmapi) { $items += "  - Embers\Binaries\Win64\dwmapi.dll" }
        if ($hasUe4ss) { $items += "  - Embers\Binaries\Win64\ue4ss\" }
        $itemList = $items -join "`n"

        $ans = Show-Alert -Icon Question -Buttons YesNo -Title "EmbersPlus - Confirm Uninstall" -Message (
            "Are you sure you want to uninstall EmbersPlus from:`n$selectedTarget`n`n" +
            "The following items will be deleted:`n$itemList"
        )
        if ($ans -ne [System.Windows.Forms.DialogResult]::Yes) {
            exit 0
        }
    }

    if (-not (Test-DirectoryWritable $destBin)) {
        if (-not (Test-IsAdmin)) {
            $ans = Show-Alert -Icon Question -Buttons YesNo -Title "EmbersPlus - Administrator Permission Required" -Message (
                "Embers is installed in a protected folder:`n$selectedTarget`n`n" +
                "Administrator permission is required to remove the mod files there.`nContinue and request permission?"
            )
            if ($ans -ne [System.Windows.Forms.DialogResult]::Yes) {
                exit 0
            }
            try {
                $argsList = @(
                    "-NoProfile",
                    "-ExecutionPolicy", "Bypass",
                    "-WindowStyle", "Hidden",
                    "-File", "`"$($MyInvocation.MyCommand.Path)`"",
                    "-BundleRoot", "`"$bundleRootNorm`"",
                    "-TargetPath", "`"$selectedTarget`""
                )
                Start-Process -FilePath "powershell.exe" -ArgumentList $argsList -Verb RunAs | Out-Null
                exit 0
            } catch {
                Show-Alert -Icon Warning -Title "EmbersPlus - Uninstall Cancelled" -Message (
                    "Administrator permission was denied or cancelled. No files were removed."
                ) | Out-Null
                exit 1
            }
        } else {
            Show-Alert -Icon Error -Title "EmbersPlus - Permission Error" -Message (
                "Cannot modify:`n$destBin`n`nPlease check folder permissions and try again."
            ) | Out-Null
            exit 1
        }
    }

    $running = Get-RunningEmbersProcesses
    if ($running.Count -gt 0) {
        $ans = Show-Alert -Icon Warning -Buttons YesNo -Title "EmbersPlus - Embers Is Running" -Message (
            "Embers is currently running and must be closed before uninstalling the mod.`n`n" +
            "Close Embers now and continue?"
        )
        if ($ans -ne [System.Windows.Forms.DialogResult]::Yes) {
            exit 0
        }
        $running | ForEach-Object {
            try { $_ | Stop-Process -ErrorAction SilentlyContinue } catch {}
        }
        Start-Sleep -Milliseconds 1200
        $stillRunning = Get-RunningEmbersProcesses
        if ($stillRunning.Count -gt 0) {
            $stillRunning | ForEach-Object {
                try { $_ | Stop-Process -Force -ErrorAction SilentlyContinue } catch {}
            }
            Start-Sleep -Milliseconds 800
        }
        if ((Get-RunningEmbersProcesses).Count -gt 0) {
            Show-Alert -Icon Error -Title "EmbersPlus - Could Not Close Embers" -Message (
                "Embers is still running and could not be closed automatically.`n" +
                "Please close it manually (or via Task Manager) and run `"3 - UNINSTALL MOD`" again."
            ) | Out-Null
            exit 1
        }
    }

    if ($hasDwmapi) {
        Remove-Item -LiteralPath $dwmapi -Force -ErrorAction Stop
    }
    if ($hasUe4ss) {
        Remove-Item -LiteralPath $ue4ssDir -Recurse -Force -ErrorAction Stop
    }
    try {
        if (Test-Path -LiteralPath $script:ConfigDir -PathType Container) {
            Remove-Item -LiteralPath $script:ConfigDir -Recurse -Force -ErrorAction SilentlyContinue
        }
    } catch {}

    $leftover = @()
    if (Test-Path -LiteralPath $dwmapi) { $leftover += "Embers\Binaries\Win64\dwmapi.dll" }
    if (Test-Path -LiteralPath $ue4ssDir) { $leftover += "Embers\Binaries\Win64\ue4ss\" }

    if ($leftover.Count -gt 0) {
        $list = ($leftover | ForEach-Object { "  - $_" }) -join "`n"
        Show-Alert -Icon Error -Title "EmbersPlus - Uninstall Incomplete" -Message (
            "Some items could not be removed:`n`n$list`n`n" +
            "Please delete them manually."
        ) | Out-Null
        exit 1
    }

    Show-Alert -Icon Information -Title "EmbersPlus - Uninstalled Successfully" -Message (
        "EmbersPlus has been completely removed from:`n$selectedTarget"
    ) | Out-Null
    exit 0

} catch {
    $msg = $_.Exception.Message
    if (-not $msg) { $msg = "An unexpected error occurred." }
    try {
        [System.Windows.Forms.MessageBox]::Show(
            "Uninstall failed:`n`n$msg",
            "EmbersPlus - Error",
            [System.Windows.Forms.MessageBoxButtons]::OK,
            [System.Windows.Forms.MessageBoxIcon]::Error
        ) | Out-Null
    } catch {}
    exit 1
}
