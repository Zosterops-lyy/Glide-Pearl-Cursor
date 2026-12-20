# Glide Pearl

A pearl-white Windows cursor theme with rose and cyan highlights. The light travels around the arrow while Windows is working, then speeds up when it is busy.

![Normal, working and busy pointers](docs/loading.gif)

**[Download Glide Pearl 6.0.2 for Windows](https://github.com/Zosterops-lyy/Glide-Pearl/raw/refs/heads/main/Glide-Pearl-6.0.2-Windows.zip)** · [Browse the cursor files](windows/) · [Download the interactive demo](https://github.com/Zosterops-lyy/Glide-Pearl/raw/refs/heads/main/Preview.html)

The Windows theme includes **17 pointer roles** and five sizes per role (32, 40, 48, 64 and 96 px). It uses standard Windows cursor files and runs without a background app.

## Install

1. Extract the Windows ZIP. Keep all files together.
2. Right-click **Install.inf** and choose **Install**. On Windows 11 you may need **Show more options** first.
3. Press **Win + R**, type `main.cpl`, then open **Pointers**. Save your current custom scheme with **Save As** if needed.
4. Select **Glide Pearl** under **Scheme** and choose **Apply**.

The installer copies the pointers to `%SystemRoot%\Cursors\GlidePearl` and registers the scheme for the current user. Windows may ask for permission. If you prefer to assign the files manually, follow the [role map](windows/README.txt) and keep the extracted folder in place.

## All 17 pointers

![The full pointer set on dark and light backgrounds](docs/pointers.png)

The first row shows Normal, Help, Working, Busy, Precision, Text and Handwriting. The second row shows Unavailable, four resize directions, Move, Alternate, Link, Location and Person.

| Feature | Windows theme | Interactive demo |
| --- | --- | --- |
| Pointer roles | 17 | 13 original roles |
| Working and Busy | Animated `.ani` files | Simulated |
| Motion trail, click glow and live refraction | Require the separate desktop app | Try them inside the preview area |

Download `Preview.html` and open it locally in a browser. Move the pointer, click either mouse button or choose **Loading**. The demo samples its own canvas for refraction. It never reads your desktop. The desktop app is distributed separately.

## Restore or uninstall

First select a different scheme in **Mouse Properties → Pointers** and click **Apply**. If you used the installer, right-click **Uninstall.inf** and choose **Install**. This removes the scheme entry and the installed cursor files. For a manual setup, remove the saved scheme and then delete its folder.

## Verification

The packaged cursors were checked for dimensions, hotspots, transparency masks, animation frames and scheme order. Windows installation has not been tested on a live desktop.

SHA-256 for the Windows ZIP

```text
a442ec19951179a9c3defb487bed2e820401440109c1e652ecf19076eea888aa
```

## Credits

Design and implementation assistance by **ChatGPT 6.3 Astra**.

[MIT License](LICENSE) · Glide contributors
