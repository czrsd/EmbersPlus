# Shared helper functions for EmbersPlus installer and launcher
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

$script:AppTitle = "EmbersPlus"
$script:ConfigDir = Join-Path $env:LOCALAPPDATA "EmbersPlus"
$script:ConfigFile = Join-Path $script:ConfigDir "install_path.txt"
$script:DefaultPath = "C:\Program Files\Embers"

function Show-Alert {
    param(
        [string]$Message,
        [string]$Title = $script:AppTitle,
        [System.Windows.Forms.MessageBoxButtons]$Buttons = [System.Windows.Forms.MessageBoxButtons]::OK,
        [System.Windows.Forms.MessageBoxIcon]$Icon = [System.Windows.Forms.MessageBoxIcon]::Information
    )
    return [System.Windows.Forms.MessageBox]::Show($Message, $Title, $Buttons, $Icon)
}

function Normalize-Path {
    param([string]$Path)
    if ([string]::IsNullOrWhiteSpace($Path)) { return "" }
    try {
        return ([System.IO.Path]::GetFullPath($Path)).TrimEnd('\', '/')
    } catch {
        return $Path.TrimEnd('\', '/')
    }
}

function Test-ValidEmbersRoot {
    param([string]$Path)
    if ([string]::IsNullOrWhiteSpace($Path)) { return $false }
    if (-not (Test-Path -LiteralPath $Path -PathType Container)) { return $false }
    $exe = Join-Path $Path "Embers.exe"
    $bin = Join-Path $Path "Embers\Binaries\Win64"
    return (Test-Path -LiteralPath $exe -PathType Leaf) -and (Test-Path -LiteralPath $bin -PathType Container)
}

function Get-SavedEmbersPath {
    if (Test-Path -LiteralPath $script:ConfigFile -PathType Leaf) {
        try {
            $saved = (Get-Content -LiteralPath $script:ConfigFile -Raw -ErrorAction Stop).Trim()
            if (Test-ValidEmbersRoot $saved) {
                return (Normalize-Path $saved)
            }
        } catch {}
    }
    return $null
}

function Save-EmbersPath {
    param([string]$Path)
    try {
        if (-not (Test-Path -LiteralPath $script:ConfigDir)) {
            New-Item -ItemType Directory -Path $script:ConfigDir -Force | Out-Null
        }
        Set-Content -LiteralPath $script:ConfigFile -Value (Normalize-Path $Path) -Encoding UTF8 -Force
    } catch {}
}

function Get-RegistryInstallPaths {
    $results = New-Object System.Collections.Generic.List[string]
    $regRoots = @(
        "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*",
        "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*",
        "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*"
    )
    foreach ($root in $regRoots) {
        try {
            Get-ItemProperty -Path $root -ErrorAction SilentlyContinue | Where-Object {
                $_.DisplayName -and $_.DisplayName -match "(?i)embers" -and $_.InstallLocation
            } | ForEach-Object {
                $results.Add($_.InstallLocation)
            }
        } catch {}
    }
    return $results
}

function Get-ShortcutInstallPaths {
    $results = New-Object System.Collections.Generic.List[string]
    $shortcutDirs = @(
        [Environment]::GetFolderPath("Desktop"),
        [Environment]::GetFolderPath("CommonDesktopDirectory"),
        [Environment]::GetFolderPath("StartMenu"),
        [Environment]::GetFolderPath("CommonStartMenu")
    ) | Where-Object { $_ -and (Test-Path -LiteralPath $_) }

    try {
        $shell = New-Object -ComObject WScript.Shell
        foreach ($dir in $shortcutDirs) {
            Get-ChildItem -LiteralPath $dir -Filter "*Embers*.lnk" -Recurse -ErrorAction SilentlyContinue | ForEach-Object {
                try {
                    $lnk = $shell.CreateShortcut($_.FullName)
                    if ($lnk.TargetPath -and ($lnk.TargetPath -match "(?i)Embers\.exe$")) {
                        $results.Add((Split-Path -Parent $lnk.TargetPath))
                    }
                } catch {}
            }
        }
    } catch {}
    return $results
}

function Find-EmbersInstallations {
    param(
        [string]$ExcludeRoot = "",
        [switch]$DeepScanIfNotFound
    )

    $excluded = Normalize-Path $ExcludeRoot
    $seen = New-Object "System.Collections.Generic.HashSet[string]" ([StringComparer]::OrdinalIgnoreCase)
    $found = New-Object System.Collections.Generic.List[string]

    function Add-IfValid([string]$candidate) {
        if ([string]::IsNullOrWhiteSpace($candidate)) { return }
        $norm = Normalize-Path $candidate
        if (-not $norm) { return }
        if ($excluded -and ($norm -ieq $excluded -or $norm.StartsWith($excluded + "\", [StringComparison]::OrdinalIgnoreCase))) {
            return
        }
        if ((Test-ValidEmbersRoot $norm) -and $seen.Add($norm)) {
            $found.Add($norm)
        }
    }

    Add-IfValid $script:DefaultPath
    if ($found.Count -gt 0 -and -not $DeepScanIfNotFound) {
        return $found
    }

    $quickCandidates = @(
        "C:\Program Files (x86)\Embers",
        "C:\Embers",
        (Join-Path $env:LOCALAPPDATA "Programs\Embers"),
        (Join-Path $env:LOCALAPPDATA "Embers")
    )
    Get-PSDrive -PSProvider FileSystem | Where-Object { $_.Root -match "^[A-Za-z]:\\$" } | ForEach-Object {
        $r = $_.Root
        $quickCandidates += (Join-Path $r "Program Files\Embers")
        $quickCandidates += (Join-Path $r "Program Files (x86)\Embers")
        $quickCandidates += (Join-Path $r "Embers")
        $quickCandidates += (Join-Path $r "Games\Embers")
    }
    foreach ($c in $quickCandidates) { Add-IfValid $c }
    foreach ($c in (Get-RegistryInstallPaths)) { Add-IfValid $c }
    foreach ($c in (Get-ShortcutInstallPaths)) { Add-IfValid $c }

    if ($found.Count -gt 0) {
        return $found
    }

    $skipDirs = New-Object "System.Collections.Generic.HashSet[string]" ([StringComparer]::OrdinalIgnoreCase)
    @(
        "Windows", "WinSxS", "`$Recycle.Bin", "`$WinREAgent", "System Volume Information",
        "Recovery", "PerfLogs", "MSOCache", "OneDriveTemp", "node_modules", ".git"
    ) | ForEach-Object { [void]$skipDirs.Add($_) }

    $drives = Get-PSDrive -PSProvider FileSystem | Where-Object {
        $_.Root -match "^[A-Za-z]:\\$" -and (Test-Path -LiteralPath $_.Root)
    }

    foreach ($drive in $drives) {
        $stack = New-Object "System.Collections.Generic.Stack[string]"
        $stack.Push($drive.Root)
        while ($stack.Count -gt 0) {
            $current = $stack.Pop()
            $normCur = Normalize-Path $current
            if ($excluded -and ($normCur -ieq $excluded)) { continue }

            $exePath = Join-Path $current "Embers.exe"
            if (Test-Path -LiteralPath $exePath -PathType Leaf) {
                Add-IfValid $current
                continue
            }

            try {
                foreach ($sub in [System.IO.Directory]::EnumerateDirectories($current)) {
                    $name = [System.IO.Path]::GetFileName($sub)
                    if ($skipDirs.Contains($name)) { continue }
                    if ($name -eq "Package Cache" -or $name -eq "Temp") { continue }
                    try {
                        $attr = [System.IO.File]::GetAttributes($sub)
                        if ($attr -band [System.IO.FileAttributes]::ReparsePoint) { continue }
                    } catch { continue }
                    $stack.Push($sub)
                }
            } catch {}
        }
    }

    return $found
}

function Show-FolderSelectionDialog {
    param(
        [string[]]$Paths,
        [string]$Prompt = "Multiple Embers installations were found. Please select which one to use:"
    )

    $form = New-Object System.Windows.Forms.Form
    $form.Text = "$script:AppTitle - Select Embers Installation"
    $form.Size = New-Object System.Drawing.Size(560, 310)
    $form.StartPosition = "CenterScreen"
    $form.FormBorderStyle = "FixedDialog"
    $form.MaximizeBox = $false
    $form.MinimizeBox = $false
    $form.TopMost = $true

    $label = New-Object System.Windows.Forms.Label
    $label.Location = New-Object System.Drawing.Point(16, 16)
    $label.Size = New-Object System.Drawing.Size(512, 36)
    $label.Text = $Prompt
    $form.Controls.Add($label)

    $listBox = New-Object System.Windows.Forms.ListBox
    $listBox.Location = New-Object System.Drawing.Point(16, 58)
    $listBox.Size = New-Object System.Drawing.Size(512, 150)
    $listBox.Font = New-Object System.Drawing.Font("Segoe UI", 9.5)
    foreach ($p in $Paths) { [void]$listBox.Items.Add($p) }
    if ($listBox.Items.Count -gt 0) { $listBox.SelectedIndex = 0 }
    $form.Controls.Add($listBox)

    $selected = $null

    $browseBtn = New-Object System.Windows.Forms.Button
    $browseBtn.Text = "Browse..."
    $browseBtn.Location = New-Object System.Drawing.Point(16, 222)
    $browseBtn.Size = New-Object System.Drawing.Size(95, 30)
    $browseBtn.Add_Click({
        $picked = Show-BrowseFolderDialog
        if ($picked) {
            $script:DialogResultPath = $picked
            $form.DialogResult = [System.Windows.Forms.DialogResult]::OK
            $form.Close()
        }
    })
    $form.Controls.Add($browseBtn)

    $okBtn = New-Object System.Windows.Forms.Button
    $okBtn.Text = "Select"
    $okBtn.Location = New-Object System.Drawing.Point(332, 222)
    $okBtn.Size = New-Object System.Drawing.Size(95, 30)
    $okBtn.Add_Click({
        if ($listBox.SelectedItem) {
            $script:DialogResultPath = [string]$listBox.SelectedItem
            $form.DialogResult = [System.Windows.Forms.DialogResult]::OK
            $form.Close()
        }
    })
    $form.AcceptButton = $okBtn
    $form.Controls.Add($okBtn)

    $cancelBtn = New-Object System.Windows.Forms.Button
    $cancelBtn.Text = "Cancel"
    $cancelBtn.Location = New-Object System.Drawing.Point(433, 222)
    $cancelBtn.Size = New-Object System.Drawing.Size(95, 30)
    $cancelBtn.DialogResult = [System.Windows.Forms.DialogResult]::Cancel
    $form.CancelButton = $cancelBtn
    $form.Controls.Add($cancelBtn)

    $script:DialogResultPath = $null
    $result = $form.ShowDialog()
    if ($result -eq [System.Windows.Forms.DialogResult]::OK -and $script:DialogResultPath) {
        return $script:DialogResultPath
    }
    return $null
}

function Show-BrowseFolderDialog {
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = "Select your main Embers installation folder (the folder containing Embers.exe)."
    $dlg.ShowNewFolderButton = $false
    if ($dlg.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        return (Normalize-Path $dlg.SelectedPath)
    }
    return $null
}

function Test-DirectoryWritable {
    param([string]$DirPath)
    try {
        $testFile = Join-Path $DirPath (".embersplus_write_test_" + [Guid]::NewGuid().ToString("N"))
        [System.IO.File]::WriteAllText($testFile, "ok")
        Remove-Item -LiteralPath $testFile -Force -ErrorAction SilentlyContinue
        return $true
    } catch {
        return $false
    }
}

function Test-IsAdmin {
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($identity)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Get-RunningEmbersProcesses {
    return @(Get-Process -Name "Embers", "Embers-Win64-Shipping" -ErrorAction SilentlyContinue)
}

function Test-ModInstalled {
    param([string]$EmbersRoot)

    $missing = New-Object System.Collections.Generic.List[string]
    $bin = Join-Path $EmbersRoot "Embers\Binaries\Win64"

    $requiredFiles = @(
        "dwmapi.dll",
        "ue4ss\UE4SS.dll",
        "ue4ss\UE4SS-settings.ini",
        "ue4ss\Mods\mods.txt",
        "ue4ss\Mods\EmbersPlus\enabled.txt",
        "ue4ss\Mods\EmbersPlus\scripts\main.lua",
        "ue4ss\Mods\EmbersPlus\scripts\toast.lua"
    )

    foreach ($rel in $requiredFiles) {
        $full = Join-Path $bin $rel
        if (-not (Test-Path -LiteralPath $full -PathType Leaf)) {
            $missing.Add($rel)
        }
    }

    $modsTxt = Join-Path $bin "ue4ss\Mods\mods.txt"
    if (Test-Path -LiteralPath $modsTxt -PathType Leaf) {
        try {
            $content = Get-Content -LiteralPath $modsTxt -Raw -ErrorAction Stop
            if ($content -notmatch "(?m)^\s*EmbersPlus\s*:\s*1\s*$") {
                $missing.Add("EmbersPlus : 1 entry in ue4ss\Mods\mods.txt")
            }
        } catch {
            $missing.Add("Readable ue4ss\Mods\mods.txt")
        }
    }

    return $missing
}
