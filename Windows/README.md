# Glide Pearl for Windows

**6.0.4** · Windows 10 version 2004 or later and Windows 11 · x64

[Full ZIP](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/latest/download/Glide-Pearl-6.0.4-Full-x64.zip) · [Classic ZIP](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/latest/download/Glide-Pearl-6.0.4-Classic.zip) · [All downloads](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor#downloads)

## Motion

1. Extract **Full** to a permanent folder and open **Glide.exe**.
2. Choose **Apply to Windows**. Close the settings window to keep the effects running.
3. Click the tray icon to reopen settings or right-click for quick controls.

Full applies 13 standard pointers and requests Help, Handwriting, Location and Person where supported. You can skip Classic when running Full. The executable is unsigned. If Windows blocks it, keep protections enabled.

## Theme

1. To use **Classic** on its own, extract the ZIP. Keep **Install.inf** beside the cursor files.
2. Right-click **Install.inf** and choose **Install**. On Windows 11, choose **Show more options** first if needed.
3. Open `main.cpl` and choose **Pointers**. Save your current scheme, select **Glide Pearl** and click **Apply**.

Classic keeps the pearl highlights and a fixed pastel glow around fine strokes. Trails, click glows and refraction require Full. To update Classic, switch to a different scheme, reinstall the new files and reselect Glide Pearl.

Classic includes 15 static and two animated pointers at 32, 40, 48, 64 and 96 px. The installer copies them to `%SystemRoot%\Cursors\GlidePearl` and registers the scheme for the current user. Keep **Uninstall.inf** for removal.

<details>
<summary>Assign pointers manually</summary>

Keep the extracted folder in place. In **Pointers**, choose **Browse** for each role, then **Save As** and **Apply**.

| Role | File |
| --- | --- |
| Normal Select | `Normal.cur` |
| Help Select | `Help.cur` |
| Working in Background | `Working.ani` |
| Busy | `Busy.ani` |
| Precision Select | `Precision.cur` |
| Text Select | `Text.cur` |
| Handwriting | `Handwriting.cur` |
| Unavailable | `Unavailable.cur` |
| Vertical Resize | `Vertical.cur` |
| Horizontal Resize | `Horizontal.cur` |
| Diagonal Resize 1 | `NWSE.cur` |
| Diagonal Resize 2 | `NESW.cur` |
| Move | `Move.cur` |
| Alternate Select | `Alternate.cur` |
| Link Select | `Link.cur` |
| Location Select | `Location.cur` |
| Person Select | `Person.cur` |

</details>

## Controls

| Action | Shortcut |
| --- | --- |
| Switch between Opal and Snow | Ctrl + Alt + F9 |
| Pause or resume | Ctrl + Alt + F10 |
| Exit and restore | Ctrl + Alt + F11 |

In the tray menu, choose a trail length or turn it off. Adjust click glow and fine pointer glow individually. Startup help explains how to launch at sign-in.

## Compatibility and privacy

For web dividers, follow the [optional Chrome extension setup](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor#browser-support). The extension is a separate download.

The **Extras** folder contains 11 shapes for apps that allow custom cursor assignments. Software that draws its own cursors may override your choices.

Preferences stay on your device. Optional refraction starts off and requires consent. It samples up to 96 × 96 pixels beneath the pointer in memory. The app does not save or transmit these images.

## Removal

- **Full** · Choose **Exit and restore**, remove any startup shortcut you created and delete the extracted folder.
- **Classic** · Apply another scheme. If you used the installer, right-click **Uninstall.inf** and choose **Install**. This removes the shared files for all users. For a manual setup, delete the saved scheme and remove the files.

## Project files

Open **Motion/Preview.html** for an offline demo. **Theme** contains the cursor files, installers and additional shapes. The Windows application is distributed as a binary.

[MIT License](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/blob/main/LICENSE) · Design and implementation assistance by **ChatGPT 6.3 Astra**.
