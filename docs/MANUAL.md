# Scale bar plugin for AvNav – manual

Version 1.0.0 · 9 December 2026 · [Nederlands](HANDLEIDING.md) · [Deutsch](HANDBUCH.md)

## Introduction

The scale bar plugin draws a scale on the AvNav chart that is correct at every zoom level. It works with AvNav release 20261102 and newer. It has been tested on Android and should also work on Raspberry Pi, Linux and Windows (not tested). Installation is the same on all platforms, see [Installing per platform](#installing-per-platform).

- **Top: metric.** Distances in km, and in m as soon as the bar is shorter than 1 km.
- **Bottom: nautical.** Distances in nm, and in yards (yd) as soon as the bar is shorter than 0.1 nm.
- **Always round values** (1, 2, 5, 10, 20, 50 ...). Decimals only appear where needed, such as 0.5 nm or 2.5 km.
- **Ticks** at 0, halfway and at the end of each bar. The distances are shown above the top bar and below the bottom bar.
- **Measured again on every redraw.** When you pan, zoom or overzoom, the plugin measures the scale again at the height of the bar. This keeps it correct at higher latitudes too.
- **Stays horizontal**, also when the chart rotates (course up).
- **Transparent by default.** Text and bars have a thin light halo, so you can read them on any chart. In night mode the text is red with a dark halo.

AvNav's built-in scale (Show ScaleLine) always stays in nm and shows values like 0.00 nm when you zoom in. This plugin replaces it.

## Requirements and files

You need AvNav 20261102 or newer. From that version on, plugins can be installed as a zip on Android. You can see your version under main menu → Version and License.

| File | Purpose |
| --- | --- |
| `avnav-scalebar-double-uom-1.0.0.zip` | The plugin. You upload this in AvNav. Download it from [Releases](../../../releases). |
| [`legacy/scalebar-user.js`](../legacy/scalebar-user.js) | Only for older AvNav versions without zip plugins (see Troubleshooting). |

The zip contains one folder, `scalebar-double-uom`, with `plugin.mjs` (the code) and `plugin.json` (version and description). You do not need to unpack the zip. Put it on the device you upload from: for the Android app the phone or tablet itself, for a Pi, Linux or Windows the device whose browser you use. See [Installing per platform](#installing-per-platform).

In AvNav the plugin is called `user-scalebar-double-uom`. The widget you place on the chart is called `ScaleBar_km_m_nm_yd`.

Plugins on Android may only contain JavaScript and CSS, no Python, because there is no Python server on Android. This plugin only uses JavaScript.

## Installing per platform

**Installation is the same on every platform:** main menu → **Plugins** → **Upload** → choose the zip. There is one zip for all platforms, because the plugin only contains JavaScript (no Python). The steps after that (own layout, widget on the chart, save, old scale off) are the same everywhere too. There are only two differences: which device you upload from, and how you reload AvNav afterwards.

| Platform | Where you upload | Reload after uploading | Folder where AvNav puts the plugin | Tested |
| --- | --- | --- | --- | --- |
| Android (AvNav app) | In the app itself. Put the zip on the phone or tablet first, for example in Downloads. | Close and restart the app | App working directory, subfolder `plugins`. With Internal Storage (default) a file manager cannot reach it. With External Storage: `Android/data/de.wellenvogel.avnav.main/files/plugins` | yes |
| Raspberry Pi with AvNav image | In a browser on a device connected to the Pi, for example `http://<pi-ip-address>:8080`, or in Firefox on the Pi's own screen. The zip must be on the device that runs that browser. | Refresh the page | `/home/pi/avnav/data/plugins` | no |
| Raspberry Pi with OpenPlotter | Same: browser to the Pi, default port 8080 | Refresh the page | AvNav data directory (the folder with `avnav_server.xml`), subfolder `plugins` | no |
| Linux (package, `avnavservice`) | Browser on the same computer (`http://localhost:8080`) or on another device in the network | Refresh the page | `~/avnav/plugins` | no |
| Windows (`avnavservice`) | Browser; the AvNav icon in the notification area → **Open** opens it | Refresh the page | `C:\Users\<name>\AvNav\plugins` (the AvNav folder in your user profile) | no |

**What about "AvNav in the browser"?** That is not a separate platform. A browser always shows the AvNav of a server: a Raspberry Pi, a Linux or a Windows computer. You install the plugin once on that server, and every browser connected to it gets it automatically: phone, tablet, laptop or the screen on board. There is nothing to install per device.

- **Layouts are stored on the server.** With a Pi, Linux or Windows your layout is saved on that computer. Every device that chooses that layout gets the same scale bar. On Android the layout is stored in the app.
- **Display Settings are per device.** Uncheck Show ScaleLine on every device or in every browser where you don't want the old scale.
- **Manual install** (Pi, Linux, Windows, or Android with External Storage) also works: unpack the zip into the `plugins` folder above, so that `plugins/scalebar-double-uom/plugin.mjs` exists, and restart AvNav. Uploading via Plugins → Upload is easier and does the same.
- **Debian packages** (system plugins) are not needed. They are meant for plugins with Python code.

Source: the AvNav documentation on [plugins](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/plugins.md), [Android](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/android.md), [Raspberry Pi](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/raspberry.md), [Linux](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/linux.md) and [Windows](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/windows.md). Notice anything odd on a platform? Please report it via [Issues](../../../issues).

## Installation step by step

Installation has five steps: upload the plugin, create your own layout, put the widget on the chart, save, and switch off the old scale. It takes about 5 minutes.

### Step 1: upload the plugin

1. Open the main menu and choose **Plugins**.
2. Tap **Upload** and choose `avnav-scalebar-double-uom-1.0.0.zip`.
3. `user-scalebar-double-uom` appears in the list. AvNav loads the plugin automatically. If the widget is not in the list later, restart the app (Android) or refresh the page in the browser (Pi, Linux, Windows).

### Step 2: create your own layout (once)

AvNav only ships system layouts, and you cannot edit those. The first time you edit, AvNav makes your own copy.

1. Open the main menu and choose **Layouts**.
2. At the top is the heading **Current** with one line, for example `system.default`. That is the layout you are using now. You can ignore the long list under **Layouts**.
3. Tap **Edit** in the button bar at the side. Do not tap a line in the list: **Edit** always works on the layout under Current.
4. A dialog "ReadOnly, select a new name" appears. `user.` is already filled in at the front. Type a name without a dot, for example `myboat`, and confirm.
5. AvNav jumps to the chart page. You are now in edit mode: the page is a little smaller, has a red border and the buttons at the side are different.

Is your own `user.` layout already Current? Then AvNav does not ask for a name and you go straight into edit mode.

### Step 3: put the scale bar on the chart

1. Tap **On Map** ("Map widgets") in the button bar. If you don't see it, tap **More** first. The button is then in the extra menu.
2. The **Map Widgets** dialog opens. Tap **Add**.
3. At the top it says **Panel: overlay**. That is correct: overlay is the layer over the chart, and you cannot change it here.
4. Tap the **New Widget** field and choose **ScaleBar_km_m_nm_yd**.
5. Adjust the settings if you like. They are explained in the next chapter, and the defaults are fine.
6. Tap **Insert** and then **Ok** in the Map Widgets dialog.

Can you choose from a list at Panel (left, bottomLeft, top ...)? Then you tapped next to the chart instead of On Map. Tap **Cancel** and start again at point 1.

### Step 4: save the layout

1. Tap **Finished** ("Finish layout") in the button bar.
2. Confirm with **Ok**. The layout is saved and active immediately.

The scale bar only appears after saving.

### Step 5: switch off the built-in scale

1. Open the main menu and choose **Display Settings**.
2. Open the **Map** group.
3. Uncheck **Show ScaleLine**.

The mapScaleBarText setting in the same group belongs to the old bar. You can leave it as it is.

## All widget settings

The settings are in the widget dialog (On Map → Add, or On Map → ScaleBar_km_m_nm_yd). Each widget on the chart has its own values, which are saved in your layout.

| Setting (in AvNav) | Values | Default | What it does |
| --- | --- | --- | --- |
| Bars | km/m + nm/yd, km/m only, nm/yd only | both | Which bars you see. With both, metric is on top and nautical below. |
| Position | auto, bottom left, bottom right, top left, top right | auto | The corner of the chart. With auto the bar sits bottom left, right of the left widget panel and above the bottom row of widgets. |
| Side distance (px) | number | 10 | Distance to the left or right edge. With auto it is the extra distance to the left panel. |
| Top/bottom distance (px) | number | 10 | Distance to the top or bottom edge. With auto it is the extra distance above the bottom widgets. |
| Max bar length (px) | number, at least 60 | 180 | Maximum length of the longest bar on screen. The real length is between about 40% and 100% of this, because the plugin always picks a round distance. |
| Switch km to m at (m) | number | 999 | The top bar shows meters as long as it is not longer than this many meters. With 999 it switches to km from 1 km on. |
| Switch nm to yd/ft below (nm) | decimal number | 0.1 | The bottom bar shows yards or feet when it is shorter than this many nautical miles. 0.1 nm is about 200 yd. |
| Small nautical unit | yards (yd), feet (ft) | yd | Unit of the bottom bar below the switch value. |
| Color | color picker | black | Color of bars and text by day. In night mode AvNav uses red. |
| Bar thickness (px) | 1 to 20 | 3 | Thickness of each bar. |
| Font size (px) | number | 13 | Size of the distance labels. |
| Background | transparent, box | transparent | Transparent: no background, with a thin light halo around text and bars. Box: a light, semi-transparent background. |

Widgets such as RTE or the clock can lie over the chart. With position auto the bar finds the free corner next to them. With the other positions the distances count from the edge of the chart.

**Night mode** is not a widget setting. The bar follows AvNav's night mode automatically: red text and bars with a dark halo.

### Examples of units per zoom level

| Roughly | Top bar | Bottom bar |
| --- | --- | --- |
| Coastal overview | 0 · 25 · 50 km | 0 · 10 · 20 nm |
| Sailing area | 0 · 2.5 · 5 km | 0 · 1 · 2 nm |
| Harbour entrance | 0 · 250 · 500 m | 0 · 0.1 · 0.2 nm |
| Harbour | 0 · 50 · 100 m | 0 · 50 · 100 yd |
| Jetty | 0 · 5 · 10 m | 0 · 5 · 10 yd |

The app shows decimals with a comma (0,5 nm). If a bar is so short that the middle number would overlap the others, the plugin leaves that number out. The tick stays.

## Changing settings later

You change settings in the edit mode of your layout, and they take effect after saving.

1. In the main menu go to **Layouts** and tap **Edit**. Because your own `user.` layout is Current, you go straight into edit mode.
2. Tap **On Map** (possibly via **More**).
3. Tap the line **ScaleBar_km_m_nm_yd** in the list.
4. Change the values and tap **Update**. Then tap **Ok**.
5. Tap **Finished** and confirm with **Ok**.

Tapping on the chart does not open the scale bar dialog. That applies to all map widgets in AvNav: you only reach them via **On Map**. You also cannot drag the bar with your finger. You set its place with Position, Side distance and Top/bottom distance.

Want to remove the bar? Open it the same way and tap **Delete**.

You only see the result after saving. Position auto is usually enough. If you choose a corner yourself, you may need to adjust the distances a few times.

## Updating, disabling and removing

You upload a new version over the old one. Your layout and settings are kept.

### Moving over from a version of 8 December 2026

Version 1.0.0 has a new plugin and widget name. AvNav therefore sees it as a different plugin, and you move over once.

1. Remove the old widget from your layout: Layouts → Edit → On Map → scalebar_ScaleBar → **Delete**.
2. On the Plugins page, delete the old plugin `user-scalebar` with **Delete**.
3. Upload `avnav-scalebar-double-uom-1.0.0.zip`.
4. Add **ScaleBar_km_m_nm_yd** via On Map and save with Finished → Ok.

The new widget starts with the default values, including Position auto.

### Updating to a new version

1. Download the new zip from [Releases](../../../releases) and put it on the device you upload from (see [Installing per platform](#installing-per-platform)). The version number is in the file name, for example `avnav-scalebar-double-uom-1.0.1.zip`.
2. In the main menu go to **Plugins** and tap **Upload**. Choose the new zip.
3. Does AvNav ask whether the existing plugin may be overwritten? Confirm. The folder in the zip is always called `scalebar-double-uom`, so AvNav recognises it as the same plugin.
4. AvNav loads the new code automatically. Sometimes AvNav says you should reload the app soon. Then restart the app (Android) or refresh the page (browser).

Check the version by tapping `user-scalebar-double-uom` on the Plugins page. The version is also in `plugin.json` in the zip.

The values stored in your layout stay in effect after an update. Want the new default values of an update? Remove the widget and add it again.

### Disabling temporarily

1. On the Plugins page, tap `user-scalebar-double-uom`.
2. Tap **Config** and disable the plugin.

The widget stays in your layout, but is not drawn while the plugin is disabled.

### Removing

1. First remove the widget from your layout: Layouts → Edit → On Map → ScaleBar_km_m_nm_yd → **Delete**. Then save with Finished → Ok.
2. On the Plugins page, tap `user-scalebar-double-uom` and choose **Delete**.
3. Want the old scale back? Check Show ScaleLine again in Display Settings → Map.

In the same dialog you can also download the plugin as a zip again, for example as a backup.

## Troubleshooting

Most problems are in the layout steps. Look up your situation in the table.

| What you see | Cause | Solution |
| --- | --- | --- |
| There are lots of system layouts. Which one should I edit? | You don't need to choose one. | Tap **Edit** in the button bar. It always works on the layout under **Current**. |
| Dialog "ReadOnly, select a new name" | Your current layout is a system layout. | Type your own name without a dot. AvNav makes a copy `user.<name>`. |
| What is "the red border around the chart"? | That is how AvNav shows you are in edit mode. | The whole page gets a little smaller, with a red line around it and different buttons. That is normal. |
| I don't see an On Map button | The button is in the extra menu. | Tap **More** in the button bar. Make sure you are in edit mode (Layouts → Edit). |
| On Map is grey | No map widgets are available: the plugin is not loaded. | Check on the Plugins page that `user-scalebar-double-uom` is listed and active. Otherwise restart the app. |
| The dialog shows "Panel" with a choice list | You tapped next to the chart instead of On Map. | Tap **Cancel** and use **On Map**. There **Panel: overlay** is fixed. |
| ScaleBar_km_m_nm_yd is not in the New Widget list | The plugin is not loaded or disabled. | Check the Plugins page, enable the plugin via Config and restart the app. |
| I don't see the bar after adding it | The layout has not been saved yet. | Tap **Finished** → **Ok**. |
| Two scale bars | The built-in scale is still on. | Display Settings → Map → uncheck **Show ScaleLine**. |
| The bar covers RTE, the clock or other widgets | The widgets lie over the chart. | Choose Position auto, or increase Side distance or Top/bottom distance. |
| Tapping the bar does nothing | Map widgets cannot be tapped or dragged. | Open the settings via **On Map** in edit mode. |
| The bar has disappeared | The AvNav setting Show User/Plugin objects is off. The bar follows that switch. | Switch Show User/Plugin objects on again in Display Settings → Map. In split mode the bar works in both halves, because each half is its own AvNav. |
| No Upload button or no zip support | Your AvNav is older than 20261102. | Update AvNav via the Play Store, or use `legacy/scalebar-user.js` (see below). |

### Older AvNav versions: user.js

Without zip plugins you can add the scale bar via the user.js file.

1. Go to the files page (Files/Download) and open the **User** subpage.
2. Tap `user.js` and choose **Edit**.
3. Paste the full content of [`legacy/scalebar-user.js`](../legacy/scalebar-user.js) at the end and save.
4. Restart AvNav. Add the widget **ScaleBar_km_m_nm_yd** via the MapWidget button on the chart page.

Do not use the plugin and user.js at the same time, or you will see two bars.

## Technical background and version history

The scale bar is an AvNav map widget. AvNav calls it on every redraw of the chart.

- **Measurement:** the plugin converts two points 100 pixels apart into longitude and latitude and calculates the great circle distance between them. If the chart is not rotated, it measures at the height of the bar. Otherwise it measures at the chart centre.
- **Round values:** the plugin picks the largest value from the series 1, 2, 5 × 10ⁿ that fits within the maximum bar length. Conversion: 1 nm = 1852 m, 1 yd = 0.9144 m, 1 ft = 0.3048 m.
- **Display:** the bar is a small HTML element over the chart, not drawn into the chart itself. That keeps it horizontal when the chart rotates.
- **No scale number (1:xxxx):** such a number depends on the physical screen size, which the plugin cannot determine reliably. The bar itself is always correct.

### Versions

| Version | Changes |
| --- | --- |
| 1.0.0 (9 December 2026) | New names: plugin scalebar-double-uom, widget ScaleBar_km_m_nm_yd. English settings with descriptions. Position auto next to the widget panels. Configurable switch to m and yd, color and thickness. Follows the AvNav switch Show User/Plugin objects. |
| 20261208.3 | Transparent by default with a light halo; background setting; default offsetX 150 and offsetY 20. |
| 20261208.2 | Thin bars touching each other; ticks at 0, halfway and end; km on top and nm below; yards as default. |
| 20261208 | First plugin version (zip). |

### License and source code

The plugin is licensed under the MIT license, © 2026 teesix. You may use, modify and distribute the code freely, as long as the copyright notice and license text are kept. The software comes without warranty. The full text is in [LICENSE](../LICENSE).

The source code, build script and releases are in this repository: [teesix/avnav-scalebar-double-uom-full-zoom](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom). New versions are under [Releases](../../../releases).

### Sources

- [AvNav source code and new documentation (folder newDoc)](https://github.com/wellenvogel/avnav)
- [Release 20261102: zip plugins, also on Android](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/versions/20261102.md)
- [Plugins: installation and structure of a zip](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/plugins.md)
- [User JavaScript and map widgets](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/userjs.md)
- [Layouts and the layout editor](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/base/layout.md)
