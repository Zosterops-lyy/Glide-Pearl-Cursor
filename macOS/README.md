# Glide Pearl for Mac

**1.0.0 preview · macOS 12 or later · Apple silicon and Intel**

[Download for Mac](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/glide-pearl-6.0.4/Glide-Pearl-Mac-1.0.0.zip) · [Theme only](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/glide-pearl-6.0.4/Glide-Pearl.cape) · [Windows downloads](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor#downloads)

The ZIP includes a menu bar app for motion and a separate theme for the pointers. You can use either part on its own.

## Turn on the trail

1. Unzip **Glide-Pearl-Mac-1.0.0.zip**. Drag **Glide Pearl Motion.app** to **Applications** and open it.
2. Move the pointer in a curve, then stop. The pink and cyan edges follow the same path as the pearl-white ribbon. Try both mouse buttons for two different soft glows.
3. Click the pointer icon in the menu bar. Choose **Short Trail**, **Medium Trail** or **Long Trail**. **Trail Off** keeps click feedback available. **Click Glow** and **Pause Effects** work independently. The app remembers your length and click settings.

The app has an ad hoc signature and has not been signed with an Apple Developer ID or notarized. macOS may block the download from opening. Keep security protections enabled. See [Apple’s guidance](https://support.apple.com/en-us/102445) or review the source and build locally.

## Apply the pearl pointers

1. Use a compatible cursor manager such as [Trace](https://github.com/User1334/Trace/releases/latest) or [Mousecape](https://github.com/alexzielenski/Mousecape/releases). These are third-party projects. Check compatibility with your macOS version before installing.
2. Import **Glide-Pearl.cape** from the ZIP. In Trace, open **Themes**, select **Glide Pearl** and apply it. If you removed the ZIP, choose **Reveal Cursor Theme…** from the Motion menu to locate the bundled copy.
3. Try hovering over text, a link and a window edge. The theme maps 25 cursor roles at 1× and 2× resolution. Two loading roles use 24-frame animations. The ordinary arrow has a fixed highlight. The app does not sample the background for live refraction.
4. For the ChatGPT sidebar, follow **Browser/INSTALL.txt** in the ZIP. Load the folder in Chrome once and keep it in place.

Trace is in alpha. Theme support and animation timing vary by macOS version and app. You may need to reapply the theme after login. Apps that draw their own cursor can override the theme. Protected surfaces and some full-screen spaces can hide the trail.

## Privacy and removal

Motion reads the current pointer position and button state to draw a small, click-through overlay. The short movement history stays in memory. Motion does not capture screen content, record keystrokes or connect to a server. Its settings are stored locally. Review your theme manager separately.

To stop the overlay, choose **Quit Glide Pearl Motion**. Restore the default cursor in your theme manager, then remove the theme and move the app to the Trash. If you loaded Browser, remove it from `chrome://extensions` before deleting the folder.

## Build from source

On a Mac with Python 3.9+ and Xcode Command Line Tools installed, download the repository source and run the following from its root.

```bash
bash macOS/build.sh
```

The script runs the renderer tests, builds both CPU architectures, verifies the ad hoc signature and bundles the browser files from the shared source. It writes a ZIP and SHA-256 checksums to `macOS/build/`. The [release build](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/actions/runs/50690351746) verified both CPU architectures and launched the unpacked app on an Apple silicon runner. Physical display tests and third-party theme import still need verification.

Design and implementation assistance by **ChatGPT 6.3 Astra**. Released under the MIT License.
