# EmbersPlus

A small runtime mod for the Embers MIDI piano visualizer. It uses [RE-UE4SS](https://github.com/UE4SS-RE/RE-UE4SS) v4.0.0 to set the app's build tier to Premium at startup. That unlocks watermark removal, 4K rendering, live MIDI recording plus the other tier-gated options in Embers.

The original Embers files stay untouched. Everything lives in `dwmapi.dll` and the `ue4ss/` folder, so removing those two puts Embers back to stock.

## Download

Get the latest `EmbersPlus.zip` from the [Releases](../../releases) page. Extract the whole archive to a folder on your PC before running anything.

## Automatic install (Windows)

1. Double-click `1 - INSTALL MOD.vbs`.
   It checks `C:\Program Files\Embers` first (the default path from the Embers installer). If it isn't there, it checks other drives and shortcuts along with registry entries before falling back to scanning for `Embers.exe`. When more than one installation turns up, a small window lets you pick which one to use.
   If Embers sits in a protected folder like Program Files, Windows asks for Administrator permission before copying files.
2. Double-click `2 - START EMBERS.vbs`.
   It closes any Embers process that is still running. Once it checks that the mod files and `mods.txt` entry are in place, it starts Embers.

After installing once, you can also launch `Embers.exe` normally. The `.vbs` files run the PowerShell scripts inside `_installer/`.

## Manual install

1. Copy the `Embers\` directory from the extracted folder into your main Embers folder (next to `Embers.exe`).
2. Merge folders when Windows asks.
3. Start `Embers.exe`.

UE4SS is configured to run without a console window.

## Uninstall

Double-click `uninstall.vbs` and confirm. It locates your installation and asks for Administrator permission if needed. Before deleting the mod files and clearing `%LOCALAPPDATA%\EmbersPlus\`, it closes Embers if it is running.

To remove it manually, delete these two entries from your Embers folder:

- `Embers\Binaries\Win64\dwmapi.dll`
- `Embers\Binaries\Win64\ue4ss\`

## Good to know

- Press `F8` while Embers is open if you ever want to re-apply the tier manually.
- On launch, Embers shows its own "Thank you for supporting Embers" message when the tier is active.
- Some antivirus tools flag `dwmapi.dll` or `UE4SS.dll` because UE4SS uses DLL proxying to load into Unreal Engine apps. Everything in this repo is plain text aside from the official UE4SS v4.0.0 binaries.
- If a script warns that files are missing, extract the whole ZIP archive before running it.
- On future Windows 11 builds that disable VBScript, you can install manually or run the scripts inside `_installer/` directly.

## What's in here

```text
EmbersPlus/
├── 1 - INSTALL MOD.vbs
├── 2 - START EMBERS.vbs
├── uninstall.vbs
├── README.txt
├── _installer/
│   ├── common.ps1
│   ├── install.ps1
│   ├── start.ps1
│   └── uninstall.ps1
└── Embers/
    └── Binaries/
        └── Win64/
            ├── dwmapi.dll
            └── ue4ss/
                ├── LICENSE
                ├── UE4SS-settings.ini
                ├── UE4SS.dll
                └── Mods/
                    ├── mods.txt
                    ├── EmbersPlus/
                    │   ├── enabled.txt
                    │   └── scripts/
                    │       ├── main.lua
                    │       └── toast.lua
                    └── shared/
```

## License

This repository is licensed under the [MIT License](LICENSE). Bundled RE-UE4SS binaries keep their own license in `Embers/Binaries/Win64/ue4ss/LICENSE`.
