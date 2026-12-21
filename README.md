# Glide Pearl

A pearl-white cursor theme for **Windows and macOS**. A single ribbon of pink and cyan light follows each turn and fades when you stop. Left and right clicks produce different soft glows.

## Downloads

| Platform | With trail and click effects | Theme only |
| --- | --- | --- |
| Windows 10 (2004+) or 11 · x64 | [Full 6.0.4 · ZIP](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/web-v1.0.1/Glide-Pearl-6.0.4-Full-x64.zip) | [Classic 6.0.4 · ZIP](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/web-v1.0.1/Glide-Pearl-6.0.4-Classic.zip) |
| macOS 12+ · Intel and Apple silicon | [Motion + Theme 1.0.0 · ZIP](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/mac-v1.0.0/Glide-Pearl-Mac-1.0.0.zip) | [Glide Pearl · .cape](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/mac-v1.0.0/Glide-Pearl.cape) |

Choose **With trail and click effects** for motion that follows your mouse. **Theme only** keeps the pearl pointers and loading animations. The Mac edition is a preview and uses a separate cursor manager for the theme.

[ChatGPT sidebar](#chatgpt-in-chrome) · [Windows setup](#windows) · [Mac setup](#macos) · [All releases](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases) · [SHA-256 checksums](SHA256SUMS.txt)

## ChatGPT in Chrome

[Web pointers 1.0.1 for Windows and macOS](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/web-v1.0.1/Glide-Pearl-ChatGPT-1.0.1.zip) · [Setup and privacy](browser/)

![Eleven web pointers on dark and light backgrounds](docs/browser.png)

The hands and three action arrows share the main pointer’s pearl finish. The six fine symbols keep their solid white strokes and soft glow. [Update from 1.0.0](browser/#update-from-100) by replacing the browser files.

Chrome has dedicated column and row cursors. For the ChatGPT sidebar, extract the ZIP, open `chrome://extensions`, enable **Developer mode** and choose **Load unpacked → Browser**. Reload ChatGPT. Keep the folder in place. Both Windows packages include the same folder, so you only need one copy.

The extension matches `https://chatgpt.com/*` and reads cursor styles. It leaves chat content and input alone. The **Extras** folder provides 11 five-size cursor files for software with custom assignments. These files do not add new Windows scheme slots.

## Windows

![Windows renderer showing the trail, click glows, loading highlight and fine pointers](docs/motion.gif)

1. Extract **Full** to a permanent folder. Open **Glide.exe** and select **Apply to Windows**.
2. Use the tray icon to change the finish, trail length or glow. Optional live refraction is exclusive to this edition and starts off.
3. Choose **Exit and restore** in the tray to bring back your original pointers.

Full applies 13 standard cursors and tries Help, Handwriting, Location and Person where supported. Classic supplies all 17 as files.

Full is unsigned. If Windows blocks it, keep protections enabled. You can try [Classic](#classic) if your device permits custom pointers.

[Setup, shortcuts and removal](windows/README.txt) · [Interactive Windows preview](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/web-v1.0.1/Preview.html) · [Full release notes](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/tag/v6.0.4)

### Classic

Extract **Classic**, open Mouse Properties with `main.cpl` and choose **Pointers → Browse**. Assign the files using the [role map](windows/README.txt), save your scheme and keep the folder in place. Windows loads the 15 static pointers and two animated pointers directly.

<details>
<summary>View all 17 Classic pointers</summary>

![Windows Classic pointers on dark and light backgrounds](docs/pointers.png)

</details>

## macOS

![Mac renderer showing one tapered trail and two click glows](docs/mac-motion.gif)

1. For **motion**, unzip the Mac download, move **Glide Pearl Motion.app** to Applications and open it. Use the menu bar icon to adjust the trail or pause the effects.
2. For **pearl pointers**, import the included **Glide-Pearl.cape** in a compatible cursor manager such as [Trace](https://github.com/User1334/Trace). In **Themes**, select **Glide Pearl** and apply it.

The two parts work independently. The arrow has a fixed highlight. Two loading pointers have animated highlights. Support varies by app and macOS version.

The preview has an ad hoc signature and lacks Apple Developer ID signing and notarization. macOS may block it. Keep security protections enabled.

[Mac setup, removal and source](macOS/) · [Local build](macOS/#build-from-source) · [Mac release notes](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/tag/mac-v1.0.0)

<details>
<summary>View the Mac pointers</summary>

![Mac pointers on dark and light backgrounds](docs/mac-pointers.png)

</details>

## About the previews

[Chromium checks](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/actions/runs/50837936267) cover the 11 web cursors, five unchanged roles, dragging and origin isolation on a simulated page at 1× and 2×. Live ChatGPT and Windows desktop testing is still pending.

Each animation uses its platform’s renderer with simulated input. The interactive HTML preview simulates Windows Full in a browser. Actual appearance can vary with your display and apps.

Design and implementation assistance by **ChatGPT 6.3 Astra**.

[MIT License](LICENSE) · Glide contributors
