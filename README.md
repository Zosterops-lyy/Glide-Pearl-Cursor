# Glide Pearl

Pearl-white pointers for Windows and macOS. A single trail follows each turn and fades as you stop. Left clicks glow pink and right clicks glow cyan.

![Windows and macOS cursors tracing mirrored paths, clicking and loading in sync](.github/preview.gif)

## Downloads

| Windows | macOS |
| :---: | :---: |
| **[Motion + theme · ZIP][win]** | **[Motion + theme · ZIP][mac]** |
| [Theme only · ZIP][classic] | [Theme only · Cape][cape] |
| Windows 10 (2004+) or 11 · x64 | macOS 12+ · Intel or Apple silicon |
| [Setup and controls · 6.0.4](Windows/README.md) | [Setup and controls · 1.0.0 preview](macOS/README.md) |

For trails and click effects, choose **Motion + theme**. Both standalone themes include animated loading pointers.

- **Windows** · Extract the Full ZIP, open **Glide.exe** and choose **Apply to Windows**. For the Classic theme alone, install **Install.inf** and select **Glide Pearl** in Mouse Properties.
- **macOS** · Move **Glide Pearl Motion.app** to Applications and open it. Import **Glide-Pearl.cape** in a compatible cursor manager to apply the theme.

Windows Full is unsigned. The macOS app is ad hoc signed and has no Apple notarization. Keep system protections enabled if either app is blocked.

## Browser support

[Download Web Cursors 1.5 for Chrome](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/latest/download/Glide-Pearl-Web-1.5.zip) · Optional on Windows and macOS

Web Cursors follows the cursor style set by each website. It draws pearl magnifiers for zooming in and out, double arrows for resizing, hands for grabbing and dragging, and pointers for cell selection, vertical text, copying, aliases and context menus. Ordinary arrows, links and text cursors keep your desktop theme.

1. Extract the ZIP to a folder you plan to keep.
2. Open `chrome://extensions`, enable **Developer mode** and click **Load unpacked**. Choose the folder containing `manifest.json`.
3. Choose site access under **Details**, then refresh open tabs. Click the extension icon to try image zoom and both dividers.

The extension uses local images on permitted HTTP and HTTPS pages. It does not read page text or send data. Browser controls, restricted pages and custom-drawn cursors may be unaffected.

<details>
<summary>View the pointer sets on light and dark backgrounds</summary>

Arrows and hands have a pearl finish. Fine shapes use solid white strokes with a soft glow.

**Windows · 17 roles**

![Windows pointer scheme](Windows/Theme/pointers.png)

**macOS · 25 roles**

![macOS pointer theme](macOS/Theme/pointers.png)

**Additional shapes · 11 roles**

![Dividers, cell selection, vertical text, zoom, hands and action arrows](Windows/Theme/Extras/pointers.png)

[Assign individual cursor files in compatible apps](Windows/Theme/Extras/README.txt). Apps that draw their own pointers may override the theme.

</details>

The animation uses simulated input and each platform's renderer. [Try the offline Windows preview][preview] · [Desktop checksums][sums]

[MIT License](LICENSE) · Design and implementation assistance by **ChatGPT 6.3 Astra**.

[win]: https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/latest/download/Glide-Pearl-6.0.4-Full-x64.zip
[classic]: https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/latest/download/Glide-Pearl-6.0.4-Classic.zip
[mac]: https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/latest/download/Glide-Pearl-Mac-1.0.0.zip
[cape]: https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/latest/download/Glide-Pearl.cape
[preview]: https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/latest/download/Preview.html
[sums]: https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/latest/download/SHA256SUMS.txt
