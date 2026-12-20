# Glide Pearl

**Full desktop edition · Windows x64 · 6.0.3**

A pearl-white pointer with a moving highlight. A single ribbon follows your hand, with pink and cyan light along its edges. Fine pointers keep a solid white stroke and a soft glow.

![Full desktop effects rendered by Glide Pearl. A curved trail, two click glows, a rotating loading highlight and fine pointer glow.](docs/motion.gif)

**[Download the full desktop app for Windows (ZIP)](https://github.com/Zosterops-lyy/Glide-Pearl/raw/refs/heads/main/Glide-Pearl-6.0.3-Full-x64.zip)** &nbsp; · &nbsp; [Download the interactive preview](https://github.com/Zosterops-lyy/Glide-Pearl/raw/refs/heads/main/Preview.html) &nbsp; · &nbsp; [Checksums](SHA256SUMS.txt)

> The portable app is unsigned. Windows Smart App Control may block it. Keep your protections enabled. If blocked, use the signed Store edition if you have access or try [Classic](#classic).

## Start the full app

1. Extract the **Full x64** ZIP to a permanent folder. Exit any running copy of Glide Pearl first.
2. Open **Glide.exe** to preview the effects, then choose **Apply to Windows**. No INF installation is needed.
3. Move the pointer, try left and right clicks, and hover over text. The default finish is **Opal**, with a medium trail and fine pointer glow.
4. Close the settings window to keep the effects running. Click the tray icon to reopen settings, or right-click for quick controls.

The full app runs on Windows 10 version 2004 or later and Windows 11 on x64. It temporarily replaces 13 system pointer roles. Apps with custom cursors and protected windows may look different.

## Customize the effects

- **Finish** switches between Opal and Snow. **Trail** cycles through Off, Short, Medium and Long.
- **Click glow** gives left and right clicks different colours. **Fine pointer glow** controls the haze around text, move and resize pointers.
- **Live refraction** bends the background inside the pointer. It starts off and requires confirmation. The app samples up to 96 × 96 screen pixels under the pointer in memory. It does not save images or transmit data.
- **Startup help** explains how to add a shortcut if you want the app to start at sign-in. The portable build stores preferences separately from the Store version.

| Shortcut | Action |
| --- | --- |
| Ctrl + Alt + F9 | Switch finishes |
| Ctrl + Alt + F10 | Pause or resume |
| Ctrl + Alt + F11 | Exit and restore |

To remove the app, choose **Exit and restore** from the tray, remove any startup shortcut you created and delete the extracted folder. If needed, run `main.cpl` and reapply your saved scheme on the **Pointers** tab.

## Classic

[Download Classic 6.0.2 (ZIP)](https://github.com/Zosterops-lyy/Glide-Pearl/raw/refs/heads/main/Glide-Pearl-6.0.2-Windows.zip) · [Pointer files](windows/) · [Manual setup and removal](windows/README.txt)

Classic is the optional Windows scheme. It includes 15 static pointers and two animated loading pointers in five sizes. It runs without a tray app. The motion trail, click glow, fine pointer glow and refraction above require **Full**.

<details>
<summary>Show the Classic pointers and installation steps</summary>

![Classic pointers on light and dark backgrounds](docs/pointers.png)

Extract the Classic ZIP, right-click **Install.inf** and choose **Install**. Open `main.cpl` → **Pointers** and apply **Glide Pearl**. To remove Classic, apply another scheme first, then right-click **Uninstall.inf** and choose **Install**.

</details>

## Preview and verification

Open the downloaded `Preview.html` locally. The interactive demo uses its own canvas. The animated image above was rendered with the desktop engine and shows several pointer roles together. It is not a Windows screen recording.

The release was checked with 11,648 rendered frames, 16 simulated Windows scenarios, browser preview tests and ZIP integrity checks. Live Windows installation remains unverified.

## Credits

Design and implementation assistance by **ChatGPT 6.3 Astra**.

[MIT License](LICENSE) · Glide contributors
