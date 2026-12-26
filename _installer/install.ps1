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
    $sourceEmbers = Join-Path $bundleRootNorm "Embers"

    $sourceCheck = @(
        "Binaries\Win64\dwmapi.dll",
        "Binaries\Win64\ue4ss\UE4SS.dll",
        "Binaries\Win64\ue4ss\UE4SS-settings.ini",
        "Binaries\Win64\ue4ss\Mods\mods.txt",
        "Binaries\Win64\ue4ss\Mods\EmbersPlus\enabled.txt",
        "Binaries\Win64\ue4ss\Mods\EmbersPlus\scripts\main.lua",
        "Binaries\Win64\ue4ss\Mods\EmbersPlus\scripts\toast.lua"
    )
    $missingSource = $sourceCheck | Where-Object { -not (Test-Path -LiteralPath (Join-Path $sourceEmbers $_) -PathType Leaf) }
    if (-not (Test-Path -LiteralPath $sourceEmbers -PathType Container) -or $missingSource.Count -gt 0) {
        Show-Alert -Icon Error -Title "EmbersPlus - Installer Error" -Message (
            "Some mod bundle files are missing.`n`n" +
            "Please make sure you extracted the ENTIRE EmbersPlus.zip archive into a folder before running `"1 - INSTALL MOD`"."
        ) | Out-Null
        exit 1
    }

    $selectedTarget = $null
    if ($TargetPath -and (Test-ValidEmbersRoot $TargetPath)) {
        $selectedTarget = Normalize-Path $TargetPath
    } else {
        $found = @(Find-EmbersInstallations -ExcludeRoot $bundleRootNorm)

        if ($found.Count -eq 0) {
            $ans = Show-Alert -Icon Warning -Buttons YesNo -Title "EmbersPlus - Embers Not Found" -Message (
                "Could not automatically find your Embers installation folder.`n`n" +
                "Checked default location:`n$script:DefaultPath`n`n" +
                "Would you like to browse and select your Embers folder manually?"
            )
            if ($ans -ne [System.Windows.Forms.DialogResult]::Yes) {
                exit 0
            }
            $picked = Show-BrowseFolderDialog
            if (-not $picked) { exit 0 }
            if (-not (Test-ValidEmbersRoot $picked)) {
                Show-Alert -Icon Error -Title "EmbersPlus - Invalid Folder" -Message (
                    "The selected folder does not appear to be a valid Embers installation:`n$picked`n`n" +
                    "Please select the main folder that contains Embers.exe and Embers\Binaries\Win64\."
                ) | Out-Null
                exit 1
            }
            $selectedTarget = $picked
        } elseif ($found.Count -eq 1) {
            $selectedTarget = $found[0]
        } else {
            $picked = Show-FolderSelectionDialog -Paths $found -Prompt (
                "Multiple Embers installations were found on your PC.`nPlease choose which one to install EmbersPlus into:"
            )
            if (-not $picked) { exit 0 }
            if (-not (Test-ValidEmbersRoot $picked)) {
                Show-Alert -Icon Error -Title "EmbersPlus - Invalid Folder" -Message (
                    "The selected folder does not appear to be a valid Embers installation:`n$picked`n`n" +
                    "Please select the main folder that contains Embers.exe and Embers\Binaries\Win64\."
                ) | Out-Null
                exit 1
            }
            $selectedTarget = $picked
        }
    }

    $destBin = Join-Path $selectedTarget "Embers\Binaries\Win64"
    if (-not (Test-DirectoryWritable $destBin)) {
        if (-not (Test-IsAdmin)) {
            $ans = Show-Alert -Icon Question -Buttons YesNo -Title "EmbersPlus - Administrator Permission Required" -Message (
                "Embers is installed in a protected folder:`n$selectedTarget`n`n" +
                "Administrator permission is required to copy the mod files there.`nContinue and request permission?"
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
                Show-Alert -Icon Warning -Title "EmbersPlus - Installation Cancelled" -Message (
                    "Administrator permission was denied or cancelled. No files were changed."
                ) | Out-Null
                exit 1
            }
        } else {
            Show-Alert -Icon Error -Title "EmbersPlus - Permission Error" -Message (
                "Cannot write to:`n$destBin`n`nPlease check folder permissions and try again."
            ) | Out-Null
            exit 1
        }
    }

    $running = Get-RunningEmbersProcesses
    if ($running.Count -gt 0) {
        $ans = Show-Alert -Icon Warning -Buttons YesNo -Title "EmbersPlus - Embers Is Running" -Message (
            "Embers is currently running and must be closed before installing the mod.`n`n" +
            "Close Embers now and continue installation?"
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
                "Please close it manually (or via Task Manager) and run `"1 - INSTALL MOD`" again."
            ) | Out-Null
            exit 1
        }
    }

    $destEmbers = Join-Path $selectedTarget "Embers"
    Copy-Item -LiteralPath (Join-Path $sourceEmbers "*") -Destination $destEmbers -Recurse -Force -ErrorAction Stop

    $missingAfter = @(Test-ModInstalled -EmbersRoot $selectedTarget)
    if ($missingAfter.Count -gt 0) {
        $list = ($missingAfter | ForEach-Object { "  - $_" }) -join "`n"
        Show-Alert -Icon Error -Title "EmbersPlus - Verification Failed" -Message (
            "The installer copied files, but verification found missing or invalid items:`n`n$list`n`n" +
            "Target folder: $selectedTarget"
        ) | Out-Null
        exit 1
    }

    Save-EmbersPath -Path $selectedTarget

    Show-Alert -Icon Information -Title "EmbersPlus - Installed Successfully" -Message (
        "EmbersPlus has been installed successfully!`n`n" +
        "Installed to:`n$selectedTarget`n`n" +
        "You can now double-click `"2 - START EMBERS`" to launch Embers with the mod verified."
    ) | Out-Null
    exit 0

} catch {
    $msg = $_.Exception.Message
    if (-not $msg) { $msg = "An unexpected error occurred." }
    try {
        [System.Windows.Forms.MessageBox]::Show(
            "Installation failed:`n`n$msg",
            "EmbersPlus - Error",
            [System.Windows.Forms.MessageBoxButtons]::OK,
            [System.Windows.Forms.MessageBoxIcon]::Error
        ) | Out-Null
    } catch {}
    exit 1
}
