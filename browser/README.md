# Glide Pearl in Chrome

The **Browser** folder in each [Glide Pearl ZIP](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor#downloads) supplies the cursor shapes that Chrome draws for ChatGPT. It follows the CSS cursor requested by the page. For example, a sidebar divider has a center bar, while a window edge uses the ordinary resize arrow.

## Install

1. Keep **Browser** in a permanent location. If you have a source checkout, use the **browser** directory.
2. Open `chrome://extensions`, enable **Developer mode**, choose **Load unpacked** and select the folder containing `manifest.json`. Use one copy per profile and respect any limits on local extensions.
3. Reload ChatGPT and drag the sidebar divider.

To update, replace the files in place, click the extension’s reload icon and refresh ChatGPT. To uninstall, choose **Remove** on the extension card and refresh ChatGPT before deleting the folder.

![Cursor styles on light and dark backgrounds](../docs/browser.png)

Dividers, cell selection, vertical text and zoom use fine white strokes with diffuse light. Grab, grabbing, copy, alias and context menu use pearl highlights. All 11 shapes have 1× and 2× artwork.

## Site access

The extension runs on `https://chatgpt.com/*`. It checks the cursor style on the hovered element and marks that element temporarily. It does not read conversations, store input or send data. It leaves custom image cursors, embedded frames, browser controls and other sites alone.

Independent community project. No affiliation with OpenAI or Google.

Design and implementation assistance by **ChatGPT 6.3 Astra**.
