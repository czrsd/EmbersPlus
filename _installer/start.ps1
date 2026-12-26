param(
    [string]$BundleRoot = ""
)

$ErrorActionPreference = "Stop"

try {
    $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
    if ([string]::IsNullOrWhiteSpace($BundleRoot)) {
        $BundleRoot = Split-Path -Parent $scriptDir
    }
    . (Join-Path $scriptDir "common.ps1")

    $bundleRootNorm = Normalize-Path $BundleRoot

    $running = Get-RunningEmbersProcesses
    if ($running.Count -gt 0) {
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
            Show-Alert -Icon Error -Title "EmbersPlus - Could Not Stop Embers" -Message (
                "An existing Embers process is still running and could not be stopped.`n`n" +
                "Please close Embers from Task Manager and run `"2 - START EMBERS`" again."
            ) | Out-Null
            exit 1
        }
    }

    $selectedTarget = Get-SavedEmbersPath
    if (-not $selectedTarget) {
        $found = @(Find-EmbersInstallations -ExcludeRoot $bundleRootNorm)

        if ($found.Count -eq 0) {
            $ans = Show-Alert -Icon Warning -Buttons YesNo -Title "EmbersPlus - Embers Not Found" -Message (
                "Could not find your Embers installation folder.`n`n" +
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
                    "Please select the main folder containing Embers.exe."
                ) | Out-Null
                exit 1
            }
            $selectedTarget = $picked
        } elseif ($found.Count -eq 1) {
            $selectedTarget = $found[0]
        } else {
            $picked = Show-FolderSelectionDialog -Paths $found -Prompt (
                "Multiple Embers installations were found on your PC.`nPlease choose which one to start:"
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
        Save-EmbersPath -Path $selectedTarget
    }

    $missing = @(Test-ModInstalled -EmbersRoot $selectedTarget)
    if ($missing.Count -gt 0) {
        $list = ($missing | ForEach-Object { "  - $_" }) -join "`n"
        Show-Alert -Icon Error -Title "EmbersPlus - Mod Not Verified" -Message (
            "EmbersPlus is not completely installed in:`n$selectedTarget`n`n" +
            "Missing or invalid items:`n$list`n`n" +
            "Please run `"1 - INSTALL MOD`" first, then try again."
        ) | Out-Null
        exit 1
    }

    $exePath = Join-Path $selectedTarget "Embers.exe"
    Start-Process -FilePath $exePath -WorkingDirectory $selectedTarget | Out-Null
    exit 0

} catch {
    $msg = $_.Exception.Message
    if (-not $msg) { $msg = "An unexpected error occurred." }
    try {
        [System.Windows.Forms.MessageBox]::Show(
            "Failed to start Embers:`n`n$msg",
            "EmbersPlus - Error",
            [System.Windows.Forms.MessageBoxButtons]::OK,
            [System.Windows.Forms.MessageBoxIcon]::Error
        ) | Out-Null
    } catch {}
    exit 1
}
