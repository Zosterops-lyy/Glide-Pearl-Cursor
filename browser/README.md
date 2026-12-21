# Glide Pearl

The same pearl finish and soft white strokes carry over to web apps. A spreadsheet can use the cell and divider shapes, a map can switch from an open hand to a closed one, and a document viewer can use both zoom pointers.

![Eleven pointer shapes on light and dark backgrounds](../docs/browser.png)

## Install

1. Extract a [Glide Pearl ZIP](https://github.com/Zosterops-lyy/Glide-Pearl-Cursor#downloads). Keep **Browser** in a permanent folder. From a source checkout, use **browser**.
2. Open the extensions page in a compatible Chromium browser. Turn on **Developer mode**, choose **Load unpacked** and select the folder containing `manifest.json`.
3. Open a regular web page, click the **Glide Pearl** extension icon and choose **Enable on this site**. Confirm the permission and refresh the page. For use across sites, **Enable on all websites** is optional.

To change access, reopen the same controls and refresh affected pages. To update, replace the files in place, reload the extension and refresh your tabs. To uninstall, remove the extension before deleting its folder.

## Coverage and privacy

The page chooses the cursor keyword. Glide Pearl supplies the matching 1× or 2× image for column and row resizing, cells, vertical text, zoom, grab, grabbing, copy, alias and context menus. Standard pointers, custom images, browser controls and protected pages keep their usual appearance.

There are no required website grants. Opening the controls uses temporary tab access to identify the current site. The browser remembers the permissions you choose. On permitted pages and frames, the script reads the CSS cursor of the hovered element and marks it temporarily. It does not read page text, record input or send data to a server.

Design and implementation assistance by **ChatGPT 6.3 Astra**.
