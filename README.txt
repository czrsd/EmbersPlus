EmbersPlus (created by Cursed)
==============================

IMPORTANT: Extract the ENTIRE ZIP archive into a folder first before
running the installer scripts.

------------------------------------------------------------------------

Method 1: Automatic Installation (Recommended)
----------------------------------------------
1. Double-click "1 - INSTALL MOD.vbs" and follow the prompt.
2. Double-click "2 - START EMBERS.vbs" (or launch Embers normally).

Method 2: Manual Installation
-----------------------------
1. Copy the "Embers\" folder from this extracted archive into your main
   Embers installation folder (the one containing Embers.exe).
2. When Windows asks to merge folders, click Yes (no original Embers
   files are overwritten).
3. Launch Embers.exe as usual.


Uninstall
---------
Automatic:
- Double-click "3 - UNINSTALL MOD.vbs" and confirm removal.

Manual:
- Delete these two items from your Embers installation folder:
  - Embers\Binaries\Win64\dwmapi.dll
  - Embers\Binaries\Win64\ue4ss\


------------------------------------------------------------------------

Transparency & Security
-----------------------
- All mod code (Embers\Binaries\Win64\ue4ss\Mods\EmbersPlus\scripts\*.lua)
  and all .vbs installer scripts are plain text. Right-click -> Edit to
  inspect every line before running anything.
- dwmapi.dll and UE4SS.dll are unmodified official RE-UE4SS v4.0.0 files
  (github.com/UE4SS-RE/RE-UE4SS). If you prefer, you can verify their
  hashes or download them directly from the official RE-UE4SS release.
- Note: Because dwmapi.dll is a mod loader proxy and the installers use
  .vbs scripts, Windows Defender may show a false-positive warning.
