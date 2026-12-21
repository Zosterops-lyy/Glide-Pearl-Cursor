# Glide Pearl

A pearl-white cursor theme for Windows and macOS. A single ribbon of light follows the curve of your movement and fades as you stop. Left and right clicks glow pink and cyan.

![A single curved trail, soft click glows and a moving highlight on the loading pointer](docs/motion.gif)

## Downloads

| Platform | Trail and click effects | Theme only |
| --- | --- | --- |
| Windows 10 (2004+) and 11 | [Full 6.0.4 · x64 ZIP](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/glide-pearl-6.0.4/Glide-Pearl-6.0.4-Full-x64.zip) | [Classic 6.0.4 · ZIP](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/glide-pearl-6.0.4/Glide-Pearl-6.0.4-Classic.zip) |
| macOS 12+ · Intel and Apple silicon | [Motion + Theme 1.0.0 · Preview ZIP](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/glide-pearl-6.0.4/Glide-Pearl-Mac-1.0.0.zip) | [Glide Pearl · .cape](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/glide-pearl-6.0.4/Glide-Pearl.cape) |

Choose the theme alone for pearl pointers and animated loading highlights. Choose Full or Motion for a trail and click feedback.

[Download the interactive preview](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/glide-pearl-6.0.4/Preview.html) · [Windows setup](#windows) · [Mac setup](#macos) · [Checksums](SHA256SUMS.txt)

<details>
<summary>See the pointers on light and dark backgrounds</summary>

Arrows and hands catch a thin band of color on a pearly surface. Fine pointers have a solid white stroke with a soft glow around it.

**Windows**

![Windows cursor scheme with 17 roles](docs/pointers.png)

**macOS**

![Mac cursor theme](docs/mac-pointers.png)

**Web cursors**

![Dividers, text, cell, zoom, hand and action pointers](docs/browser.png)

</details>

## Windows

1. Extract **Full** to a permanent folder. Open **Glide.exe** and choose **Apply to Windows**.
2. Use the tray icon to adjust the finish, trail length and glow. Live refraction is optional and starts off.
3. Choose **Exit and restore** to return to your previous pointers.

Full is unsigned. If Windows blocks it, keep security protections on. Classic works on devices that allow custom cursor files.

### Classic

Extract **Classic**, right-click **Install.inf** and choose **Install**. Open `main.cpl`, select **Pointers → Glide Pearl** and click **Apply**. For manual setup, use **Browse** and the [role map](windows/README.txt).

Both ZIPs include **Extras** for apps that let you assign custom cursors. For the ChatGPT sidebar, open `chrome://extensions`, turn on **Developer mode**, choose **Load unpacked → Browser** and refresh ChatGPT. Keep that folder in place.

[Windows controls, setup and removal](windows/README.txt)

## macOS

![The Mac trail follows a curve and fades after a click](docs/mac-motion.gif)

1. Move **Glide Pearl Motion.app** to Applications and open it. Use the menu bar icon to adjust or pause the effects.
2. Import **Glide-Pearl.cape** into a compatible theme manager such as [Trace](https://github.com/User1334/Trace). In **Themes**, apply **Glide Pearl**.
3. For matching pointers on ChatGPT, [load the included Browser folder in Chrome](browser/#install) and refresh the page.

Motion and the theme work independently. The Mac preview is ad hoc signed and has no Apple notarization. If macOS blocks it, keep security protections on.

[Mac setup, removal and source](macOS/) · [Build from source](macOS/#build-from-source)

The animations use simulated input. Appearance varies by display and app.

Design and implementation assistance by **ChatGPT 6.3 Astra**.

[MIT License](LICENSE) · Glide contributors
