# Glide Pearl

A pearl-white pointer with a single tapered trail. Pink and cyan light follow the curve of your hand. When you stop, the ribbon fades away.

**[Windows · Full 6.0.3](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/raw/refs/heads/main/Glide-Pearl-6.0.3-Full-x64.zip)** &nbsp; · &nbsp; **[Mac · Motion + Theme 1.0.0](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/mac-v1.0.0/Glide-Pearl-Mac-1.0.0.zip)** &nbsp; · &nbsp; [Windows Classic](#classic)

[Windows setup](#windows) &nbsp; · &nbsp; [Mac setup](#macos) &nbsp; · &nbsp; [Checksums](SHA256SUMS.txt)

## macOS

![Mac renderer preview of a pearl-white ribbon with pink and cyan edges and two click glows](docs/mac-motion.gif)

[Download Motion + Theme (ZIP)](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/mac-v1.0.0/Glide-Pearl-Mac-1.0.0.zip) · [Theme only (.cape)](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/mac-v1.0.0/Glide-Pearl.cape) · [Mac guide and source](macOS/) · [Release notes](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/tag/mac-v1.0.0)

**Preview for macOS 12 or later · Apple silicon and Intel**

1. For the **trail and click glow**, unzip the Mac download, move **Glide Pearl Motion.app** into Applications and open it. Click the pointer icon in the menu bar to change trail length, toggle click feedback or pause.
2. For the **matching pointers**, import **Glide-Pearl.cape** in a compatible cursor manager such as [Trace](https://github.com/User1334/Trace) and apply it under **Themes**. The theme and app work independently.

![Mac theme on dark and light backgrounds](docs/mac-pointers.png)

The GIF combines the Mac trail renderer with the theme arrow on a simulated path. The arrow has a fixed highlight. Two loading cursors have animated highlights. [GitHub Actions](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/actions/runs/50690351746) verified both CPU architectures and launched the packaged app on a Mac runner. Theme support varies by app and macOS version. Live refraction is exclusive to Windows Full.

> The Mac preview is ad hoc signed, without an Apple Developer ID signature or notarization. macOS may block it. Keep security protections enabled. See the [local build instructions](macOS/#build-from-source).

## Windows

**Full desktop edition · Windows x64 · 6.0.3**

![Full desktop effects rendered by Glide Pearl. A curved trail, two click glows, a rotating loading highlight and fine pointer glow.](docs/motion.gif)

**[Download the full desktop app for Windows (ZIP)](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/raw/refs/heads/main/Glide-Pearl-6.0.3-Full-x64.zip)** &nbsp; · &nbsp; [Download the interactive preview](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/raw/refs/heads/main/Preview.html) &nbsp; · &nbsp; [Checksums](SHA256SUMS.txt)

> Full uses an unsigned app. If Windows blocks `Glide.exe`, keep security protections on. [Classic](#classic) works without an app if your device allows custom pointers.

### Start the full app

1. Extract the **Full x64** ZIP to a permanent folder. Exit any running copy of Glide Pearl first.
2. Open **Glide.exe** to preview the effects, then choose **Apply to Windows**. No INF installation is needed.
3. Move the pointer, try left and right clicks, and hover over text. The default finish is **Opal**, with a medium trail and fine pointer glow.
4. Close the settings window to keep the effects running. Click the tray icon to reopen settings, or right-click for quick controls.

The full app runs on Windows 10 version 2004 or later and Windows 11 on x64. It temporarily replaces 13 system pointer roles. Apps with custom cursors and protected windows may look different.

### Customize the effects

- **Finish** switches between Opal and Snow. **Trail** cycles through Off, Short, Medium and Long.
- **Click glow** gives left and right clicks different colours. **Fine pointer glow** controls the haze around text, move and resize pointers.
- **Live refraction** bends the background inside the pointer. It starts off and requires confirmation. The app samples up to 96 × 96 screen pixels under the pointer in memory. It does not save images or transmit data.
- **Startup help** explains how to add a shortcut if you want the app to start at sign-in. The app saves preferences for the current Windows user.

| Shortcut | Action |
| --- | --- |
| Ctrl + Alt + F9 | Switch finishes |
| Ctrl + Alt + F10 | Pause or resume |
| Ctrl + Alt + F11 | Exit and restore |

To remove the app, choose **Exit and restore** from the tray, remove any startup shortcut you created and delete the extracted folder. If needed, run `main.cpl` and reapply your saved scheme on the **Pointers** tab.

### Classic

[Download Classic 6.0.2 (ZIP)](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/raw/refs/heads/main/Glide-Pearl-6.0.2-Windows.zip) · [Pointer files](windows/) · [Manual setup and removal](windows/README.txt)

Choose **Classic** if you want the pearl-white pointers without a background app. Windows loads the 15 static `.cur` files and two animated `.ani` files directly. Working and Busy still animate. The motion trail, click glow, fine pointer glow and refraction require **Full**.

**If Windows blocks Full**, you can try Classic without running `Glide.exe` or installing an INF file. A device policy that prevents custom pointers can still block this option.

1. Extract Classic to a permanent folder. Press **Win + R**, type `main.cpl` and press **Enter**.
2. Open **Pointers**. Save your current scheme with **Save As** if needed.
3. Under **Customize**, choose **Normal Select** → **Browse**, open `Normal.cur` and click **Apply**.
4. For animated loading, assign `Working.ani` to **Working in Background** and `Busy.ani` to **Busy**. The [role map](windows/README.txt) covers the other pointers. Save the new scheme and keep the folder in place.

<details>
<summary>Show all 17 pointers and the optional INF installer</summary>

![Classic pointers on light and dark backgrounds](docs/pointers.png)

Extract the Classic ZIP, right-click **Install.inf** and choose **Install**. Open `main.cpl` → **Pointers** and apply **Glide Pearl**. To remove Classic, apply another scheme first, then right-click **Uninstall.inf** and choose **Install**.

</details>

### Windows preview and verification

Open the downloaded `Preview.html` locally. The interactive demo uses its own canvas. The Windows animation was rendered with the desktop engine and shows several pointer roles together. It is not a Windows screen recording.

The release was checked with 11,648 rendered frames, 16 simulated Windows scenarios, browser preview tests and ZIP integrity checks. Live Windows installation remains unverified.

## Credits

Design and implementation assistance by **ChatGPT 6.3 Astra**.

[MIT License](LICENSE) · Glide contributors
