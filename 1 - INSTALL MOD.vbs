Option Explicit

Dim fso, shell, scriptDir, psScript, cmd
Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")

scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
psScript = fso.BuildPath(scriptDir, "_installer\install.ps1")

If Not fso.FileExists(psScript) Then
    MsgBox "Could not find installer script." & vbCrLf & vbCrLf & _
           "Please extract the ENTIRE EmbersPlus.zip archive into a folder before running ""1 - INSTALL MOD"".", _
           vbCritical, "EmbersPlus - Installer Error"
    WScript.Quit 1
End If

cmd = "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & psScript & """ -BundleRoot """ & scriptDir & """"
shell.Run cmd, 0, False
