# Glide Pearl for ChatGPT

A small, optional Chrome extension for **https://chatgpt.com/** on Windows and macOS. Use it on its own or alongside Glide Pearl.

Chrome supplies its own column and row dividers on Windows. Replacing the system resize arrows alone leaves these dividers unchanged. This theme uses the computed CSS cursor, so it works without depending on a particular sidebar layout.

## Install

1. Download the [browser ZIP](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor/releases/download/v6.0.4/Glide-Pearl-ChatGPT-1.0.0.zip) and extract it to a permanent folder. Both Windows ZIPs also include the same **Browser** folder. Install only one copy.
2. In Chrome, open `chrome://extensions`. Enable **Developer mode**, select **Load unpacked** and choose the **Browser** folder containing `manifest.json`. If using a checkout, select the repository’s **browser** folder.
3. Reload any open ChatGPT tabs. Move the pointer over the sidebar divider, drag it and release. A split arrow with a center bar should appear when the page requests a column divider. The ordinary double arrow is still used for horizontal window resizing.
4. To remove it, choose **Remove** on the extension card and refresh ChatGPT. To update it, replace the files in place, click the extension’s reload icon and refresh ChatGPT.

Use only if your browser allows local extensions. Review the two small text files `manifest.json` and `pearl.js` before installing. The CSS file contains the images.

## Coverage

![Browser pointers in dark and light themes](../docs/browser.png)

Column and row dividers, cell selection, vertical text, zoom in and out, grab and grabbing, copy, alias and context menu have dedicated 1× and 2× artwork. Standard system pointers remain under desktop control. The theme does not replace custom image cursors, browser controls, native drag feedback, middle-button scrolling, other sites or embedded frames.

## Access

Chrome grants the content script access to the matching site. The script checks the CSS cursor keyword on the hovered element and adds a temporary attribute. It leaves mouse events alone. It does not inspect conversations, save input or transmit data. There is no background process or remote code.

Independent project. No affiliation with OpenAI or Google.

Design and implementation assistance by **ChatGPT 6.3 Astra**.
