# Glide Pearl for macOS

**1.0.0 preview** · macOS 12 or later · Intel and Apple silicon

[Motion + Theme ZIP](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/latest/download/Glide-Pearl-Mac-1.0.0.zip) · [Theme only](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/latest/download/Glide-Pearl.cape) · [All downloads](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor#downloads)

## Motion

1. Extract **Motion + Theme** and move **Glide Pearl Motion.app** to **Applications**.
2. Open the app. Move the pointer in a curve, then stop to see the trail fade.
3. Click the pointer icon in the menu bar to adjust the effects.

Motion and the pointer theme work independently. The app has an ad hoc signature and no Apple Developer ID signature or notarization. If macOS blocks it, keep protections enabled.

## Theme

1. Choose a compatible cursor manager such as [Trace](https://github.com/User1334/Trace/releases/latest) or [Mousecape](https://github.com/alexzielenski/Mousecape/releases).
2. Import **Glide-Pearl.cape** from the ZIP or the theme download. In Trace, select **Themes → Glide Pearl** and apply it.
3. Check the pointer over text, a link and a window edge. If you need another copy, choose **Reveal Cursor Theme…** in Motion.

The theme maps 25 roles at 1× and 2×. Two loading pointers use 24-frame highlights. The ordinary arrow has a fixed highlight. You may need to reapply the theme after login.

## Controls

| Action | Menu item |
| --- | --- |
| Adjust trail length | Short Trail, Medium Trail or Long Trail |
| Keep clicks without a trail | Trail Off |
| Toggle click feedback | Click Glow |
| Pause or resume | Pause Effects |

The app remembers your trail and click settings. The theme manager controls the cursor shapes.

## Compatibility and privacy

For image zoom, dividers and other web cursors, follow the [optional Chrome extension setup](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor#browser-support). The extension is a separate download.

Support varies by cursor manager, app and macOS version. Protected surfaces and some full-screen spaces may hide the trail.

Motion reads pointer position and button state for its click-through overlay. Recent movement stays in memory and preferences stay on your device. Motion does not capture the screen, record keystrokes or contact a server. Review your theme manager separately.

## Removal

- **Motion** · Choose **Quit Glide Pearl Motion** and move the app to the Trash.
- **Theme** · Restore your default pointers in the theme manager, then remove Glide Pearl.

## Project files

**Motion** contains the menu bar app source and build script. **Theme** contains the cursor theme and pointer sheet.

### Build from source

From the repository root on a Mac with Xcode Command Line Tools, run the following command.

```bash
bash macOS/Motion/build.sh
```

The script checks the renderer, builds both architectures, verifies the ad hoc signature and writes the ZIP and checksums to `macOS/build/`.

[MIT License](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/blob/main/LICENSE) · Design and implementation assistance by **ChatGPT 6.3 Astra**.
