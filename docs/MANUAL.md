# Scale bar plugin manual for AvNav

Plugin version 1.1.0 · manual v0.15 · 13 December 2026

This manual is also available in Dutch (Nederlands) and German (Deutsch). All language versions are in the [docs folder](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/tree/main/docs).

## Introduction

The scale bar plugin draws a scale on the AvNav chart that is correct at every zoom level. It works with AvNav release 20261102 and newer. It has been tested on Android and should also work on Raspberry Pi, Linux and Windows (not tested). Installation is the same on all platforms, see **Installing per platform**.

- **Top: metric.** Distances in km, and in m as soon as the bar is shorter than 1 km.
- **Bottom: nautical.** Distances in nm, and in yards (yd) as soon as the bar is shorter than 0.1 nm.
- **Always round values** (1, 2, 5, 10, 20, 50...). Decimals only appear where needed, such as 0.5 nm or 2.5 km.
- **Ticks** at 0, halfway and at the end of each bar. The distances are shown above the top bar and below the bottom bar.
- **Measured again on every redraw.** When panning, zooming and overzooming, the plugin measures the scale again, at the height of the bar. This keeps it correct at higher latitudes too.
- **Stays horizontal**, even when the chart rotates (course up).
- **Transparent by default.** Text and bar have a thin light outline, so you can read them on any chart. In night mode the text is red with a dark outline.

AvNav's built-in scale (Show ScaleLine) always stays in nm and shows values like 0.00 nm when you zoom in a lot. This plugin replaces it.

## Requirements and files

You need AvNav 20261102 or newer. Only from that version on can plugins be installed as a zip on Android. You can see your version via **Menu** → Version and License.

| File | Purpose |
| --- | --- |
| `avnav-scalebar-double-uom-1.0.0.zip` | The plugin. You upload this in AvNav. Download it from the [Releases page](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/releases), under the heading **Assets**. |
| [`legacy/scalebar-user.js`](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/blob/main/legacy/scalebar-user.js) | Only for older AvNav versions without zip plugins (see Troubleshooting). |

The zip contains one folder, `scalebar-double-uom`, with `plugin.mjs` (the code) and `plugin.json` (version and description). Do not unzip it! Make sure your file manager app does not unzip it either (see **step 1**). Put it on the device you upload from: for the Android app, the phone or tablet itself; for a Pi, Linux or Windows, the device on which you use the browser. See **Installing per platform**.

In AvNav the plugin is called `user-scalebar-double-uom`. The widget you put on the chart is called `ScaleBar_km_m_nm_yd`.

Plugins on Android may only contain JavaScript and CSS, no Python, because there is no Python server on Android. This plugin only uses JavaScript.

## Quick installation

For those who already know AvNav. All steps are included, without explanation. If you want to know what you are doing and why, use the **detailed installation**.

1. Download `avnav-scalebar-double-uom-1.0.0.zip` (or the newer version) from the [Releases page](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/releases) (under **Assets**) on the device you use AvNav with. Do not unzip it! Make sure your file manager app does not unzip it either.
2. **Menu** → **Plugins** → **Upload** → choose the zip.
3. **Menu** → **Layouts** → **Edit** (the button in the button bar).
   - Is Current a `system.` layout? Type a name of your own without a dot, for example `my_layout`, and tap **Ok**. AvNav creates the copy `user.my_layout`.
   - Is Current already a `user.` layout? Then AvNav asks nothing and the scale bar is added directly to that layout. If you want to use a different layout, first tap it in the list and activate it.
4. You are now on the navigation screen in edit mode (red border). Tap **On Map** → **Add**.
5. At **New Widget** choose **ScaleBar_km_m_nm_yd** → **Insert** → **Ok**.
6. Tap **Finished** → **Ok**. The scale bar appears.
7. **Menu** → **Display Settings** → **Map** → untick **Show ScaleLine** → **Ok**.
8. Tap the red icon at the top right and then **Ok** to save the changed settings on the server. You see "settings saved".

## Detailed installation with explanation

This explanation is for those who have never installed a plugin in AvNav before. Each step tells you what you see and why you do it. The pictures were taken on an Android tablet; on a phone or in a browser the screens look the same, only arranged differently. Allow 10 minutes.

Stuck? No problem. Ask an AI assistant to help you; Gemini and the free versions of ChatGPT and Claude can do that well. You can also ask a question in **Discussions**.

### First: four terms

- **Navigation screen.** The main screen with the chart, where AvNav starts. In the AvNav menu it is called **Navigation**, in the English AvNav documentation "Navigation page".
- **Menu.** The **Menu** button at the top right of the navigation screen, in the button bar, opens a slide-out menu with, among others, **Display Settings**, **Layouts** and **Plugins**.
- **Button bar.** The column of buttons on the right side of the screen. Which buttons it contains differs per page.
- **Widget.** A small window with data or a drawing, such as the speed, the clock or this scale bar. Which widgets you see and where they are is determined by the layout.

### Step 1: put the zip on your device

AvNav installs a plugin from one zip file. That file must be on the device you use AvNav with.

1. On that device, open the Releases page of this plugin:
   https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/releases
2. Look at the top version on the page (that is the newest, even if it says "Pre-release") under the heading **Assets** and tap `avnav-scalebar-double-uom-1.0.0.zip` (or the newer version).

   ![Releases page with the zip under Assets](plaatjes/S00a-releases-assets.png)

3. The browser asks where to save the file. Leave **Downloads** selected and tap **Download**.

   ![Download to Downloads](plaatjes/S00b-downloaden.png)

4. Do not unzip it! AvNav wants the zip itself. Make sure your file manager app does not unzip it either.

**Preferably download the zip directly from GitHub on the device itself**, as above. That works without problems on Android: the zip ends up in Downloads unchanged.

**Watch out with other routes.** If you send the zip to your tablet by e-mail, for example, Android or the mail app may unzip it as soon as you open the attachment. Files by Google also unzips the zip if you tap it and choose **Extract**; if the **Delete ZIP file** box is ticked, the zip is gone afterwards. You are then left with only a folder, which AvNav cannot use.

- So do not tap the zip in the file manager app. When uploading in step 2, you choose it directly from AvNav.
- Has the zip been unzipped or disappeared anyway? Download it again from the Releases page.
- Does your file manager app keep unzipping the zip? Install a different one, for example *Material Files* (free, without ads, in the Play Store). It does not unzip anything unless you ask it to.

Do you use AvNav on a Raspberry Pi, Linux or Windows via a browser? Then download the zip on the device on which that browser runs, not on the Pi itself. See **Installing per platform**.

### Step 2: upload the plugin

1. On the navigation screen, tap **Menu** at the top right.

   ![Navigation screen with the Menu button at the top right](plaatjes/S01a-kaart-menu-knop.jpg)

2. The menu slides open. Tap **Plugins**.

   ![Menu with Plugins at the bottom](plaatjes/S01b-menu-plugins.jpg)

3. You see the list of plugins that are already installed. Tap **Upload** in the button bar.

   ![Plugins page with the Upload button](plaatjes/S02-plugins-upload.png)

4. The window for choosing a file opens. Go to **Downloads** and tap `avnav-scalebar-double-uom-1.0.0.zip` (or the newer version).

   ![Choosing the file in Downloads](plaatjes/S03-bestand-kiezen.png)

5. After a few seconds `user-scalebar-double-uom` is in the list, with a green dot and **running**. The prefix `user-` indicates that you added the plugin, and that it is not a standard part of AvNav.

   ![Plugins page with user-scalebar-double-uom running](plaatjes/S04-plugin-running.png)

AvNav loads the plugin right after uploading; reloading is not necessary. Only if the scale bar is not in the list of widgets later on (step 6), restart the app (Android) or refresh the page (browser).

The plugin is now installed, but you do not see anything on the chart yet. The scale bar is a widget, and a widget only appears on the chart once you add it to your layout. You do that in the next steps.

### Step 3: what is a layout?

A **layout** is the arrangement of your screens, for example which widgets you see, and where. Think of the panel on the left with position and course, the bar at the bottom with speed and time, and the things that lie on top of the chart, like the scale bar soon. A layout applies to the navigation screen and to the dashboard pages.

You can have several layouts and also create new ones, but per device you always use one. It is called the **Current** layout. A phone and a tablet can each use a different layout.

The start of the name shows what kind of layout it is:

| Starts with | What it is | Can you edit it? |
| --- | --- | --- |
| `system.` | Supplied with AvNav, for example `system.default`. | No. AvNav makes a copy when you edit. |
| `plugin.` | Supplied with a plugin. | No. |
| `user.` | Your own layout, for example `user.my_own_layout` or `user.test_layout_1`. | Yes. |

Where is a layout stored? There are two parts:

- **The layout itself** (which widgets are where) is stored on the AvNav server: for a Raspberry Pi, Linux or Windows on that computer, for the Android app in the app itself.
- **Which layout a device uses** is stored on the device itself: in the browser, or in the AvNav app on Android. A phone and a tablet connected to the same Pi can therefore each choose a different layout. Two different browsers on the same computer also remember this separately.

If two devices choose the same layout, they get the same arrangement. If you change the layout on one device, the other device only sees the change after you reload AvNav there or choose the layout again.

Important to remember: **AvNav always edits the Current layout.**

- If you have never created a layout of your own, a `system.` layout is under Current. You then do not need to choose anything in the list: on **Edit** AvNav makes a copy of your own for you.
- Do you already have `user.` layouts of your own, for example for different purposes? Then first choose in the list the layout you want to add the scale bar to, so that it becomes Current.
- Both options are explained in detail below.

### Step 4: open the Layouts page

1. Tap **Menu** and choose **Layouts**.

   ![Menu with Layouts](plaatjes/S05a-menu-layouts.png)

2. You see two parts:
   - At the top, under **Current**, one line: the layout this device uses now. After a new installation this is usually `system.default`.
   - Below it, under **Layouts**, a list of all other layouts. You only need it if you already have layouts of your own (they start with `user.`) and want to use one of them to add the plugin to.

   ![Layouts page with Current and the Edit button](plaatjes/S05b-layouts-pagina.png)

3. If you tap a layout in the list, a window opens in which you can activate it. Only after **Activate** does it become Current. How this works is shown in case B in step 5.

### Step 5: edit the layout

Tap **Edit** in the button bar. What happens now depends on the layout under Current.

**Case A: Current is a `system.` layout (for example `system.default`).**
You are not supposed to change it. AvNav therefore makes a copy that is yours.

1. A window "ReadOnly, select a new name" appears. `user.` is already in front of the field. Type a name without a dot, for example `my_layout`, `Peter` or `test_scalebar`.

   ![Window ReadOnly, select a new name](plaatjes/S06-readonly-nieuwe-naam.png)

2. Tap **Ok**. The screen jumps to the navigation screen in edit mode. AvNav has created the layout `user.my_layout`, or whatever name you entered. It is an exact copy of the system layout and immediately becomes the Current layout.

**Case B: Current is already a `user.` layout (for example `user.my_layout`).**
AvNav then asks nothing and the scale bar is added directly to that layout. Note:

- What you add goes into this layout. If other devices use the same layout (for example a second tablet connected to the same Pi), they see the scale bar too as soon as they reload AvNav.
- Would you rather leave your existing layout untouched and build a new one, based on a system layout? Then first choose a `system.` layout in the list, activate it so that it becomes Current, and tap **Edit**. You then end up in case A and create a new layout of your own with a name of your own, based on the system layout you made Current.
- If you do want to use an existing `user.` layout to add the scale bar to, make sure it is under Current. If it is not there yet but in the list below, do this:

  1. Find the layout in the list. In the example `user.mijn_andere_layout` is under Current, and we want to use `user.mijn_bestaande_layout`.

     ![Layouts page with a user layout under Current](plaatjes/S05c-user-layout-in-lijst.png)

  2. Tap the layout. A window opens with, among others, **Delete**, **Rename**, **Copy**, **Download** and **Activate**. Tap **Activate**. (**Cancel** closes the window without changing anything.)

     ![Layout window with the Activate button](plaatjes/S05d-layout-popup-activate.png)

  3. The layout is now under Current. Then tap **Edit**.

     ![The chosen layout is under Current](plaatjes/S05e-user-layout-current.png)

  4. The screen jumps to the navigation screen in edit mode.

**How can you tell you are in edit mode of the navigation screen?**
The page is slightly smaller, there is a red border around it and the button bar has different buttons, such as **Finished**, **Undo**, **Config** and **On Map**. As long as the red border is there, you are editing the layout.

### Step 6: put the scale bar on the chart

Widgets can be in two kinds of places: in the panels around the chart, or on top of the chart. The scale bar lies on top of the chart. Such widgets are called **map widgets**, and you add them via **On Map**.

1. Tap **On Map** in the button bar (at the bottom; not visible? Then on a small screen it is behind **More**) **(1)**. The **Map Widgets** window opens. It shows the map widgets that are already in your layout; the list may be empty. Tap **Add** **(2)**.

   ![Edit mode with red border and the Map Widgets window](plaatjes/S07-bewerkmodus-map-widgets.jpg)

2. The **Select Widget** window opens. **Panel** shows **overlay**: on top of the chart. That is fixed and correct. Tap **-Select Widget-** next to **New Widget**.

   ![Select Widget with Panel overlay](plaatjes/S08-select-widget-overlay.jpg)

3. Choose **ScaleBar_km_m_nm_yd** from the list.

   ![New Widget list with ScaleBar_km_m_nm_yd](plaatjes/S09a-new-widget-lijst.jpg)

4. The window now shows the settings of the scale bar. The default values are fine for now. If you want to change something, for example the size or position: what the settings do is in the chapter **All widget settings**. Tap **Insert**.

   ![Scale bar settings with the Insert button](plaatjes/S09b-widget-instellingen-insert.jpg)

5. You are back in the **Map Widgets** window, with `ScaleBar_km_m_nm_yd` in the list. Tap **Ok**.

   ![Map Widgets with the scale bar in the list](plaatjes/S09c-map-widgets-ok.jpg)

### Step 7: save the layout

The scale bar is already at the bottom left of the chart, but the layout has not been saved yet.

1. Tap **Finished** in the button bar (at the top, with red border).

   ![Edit mode with the scale bar and the Finished button](plaatjes/S10a-finished.jpg)

2. The **Save Layout Changes?** window shows the name of your layout. Tap **Ok**. (**Discard changes** throws away everything you did in this edit session.)

   ![Save Layout Changes window](plaatjes/S10b-save-layout-changes.jpg)

3. The red border disappears. At the bottom left is the new scale bar (km/m on top, nm below). In the middle at the bottom AvNav's old scale is still visible; you switch it off in step 8.

   ![Chart with the new and the old scale](plaatjes/S10c-resultaat-twee-schalen.jpg)

### Step 8: switch off AvNav's old scale

AvNav has a scale bar of its own. It always shows nautical miles and shows values like 0.00 nm when you zoom in a lot. Switch it off, otherwise you see two scales.

1. Tap **Menu** and choose **Display Settings**.

   ![Menu with Display Settings](plaatjes/S11a-menu-display-settings.jpg)

2. The **Settings Groups** are on the left. Tap **Map**.

   ![Display Settings with the groups](plaatjes/S11b-settings-groepen.png)

3. The **Map** window opens. **Show ScaleLine** is ticked.

   ![Map settings with Show ScaleLine on](plaatjes/S11c-map-scaleline-aan.png)

4. Untick **Show ScaleLine** **(1)** and tap **Ok** **(2)**.

   ![Map settings with Show ScaleLine off](plaatjes/S11d-map-scaleline-uit.png)

Display Settings are stored on the device itself: in the browser, or in the AvNav app on Android. In step 9 you also save them on the server; on another device you can then load them via **Display Settings** → **Load**. Otherwise repeat this step on each device.

### Step 9: save the settings on the server

1. Back on the chart only the new scale bar is left. At the top right you see a red icon. It means there are changes in the settings that have not yet been saved on the server. Tap it.

   ![Chart with only the new scale bar and the red icon](plaatjes/S12a-rood-icoon.jpg)

2. The window "Settings are changed, select name to save to server" shows a name that starts with `user.settings-`. Tap **Ok** to save the changes in these user.settings.

   ![Window for saving the settings on the server](plaatjes/S12b-settings-opslaan-server.jpg)

3. You see "settings saved". The red icon is gone.

   ![Message settings saved](plaatjes/S12c-settings-saved.jpg)

Done. If you want to change something about the scale bar later, see **Changing settings later**.

## Installing per platform

**Installation is the same on every platform:** **Menu** → **Plugins** → **Upload** → choose the zip. There is one zip for all platforms, because the plugin only contains JavaScript (no Python). The steps after that (own layout, widget on the chart, save, old scale off) are the same everywhere too. The only difference is which device you upload from.

| Platform | Where you upload | Reload if the widget is missing | Folder in which AvNav puts the plugin | Tested |
| --- | --- | --- | --- | --- |
| Android (AvNav app) | In the app itself. First put the zip on the phone or tablet, for example in Downloads. | Close the app and start it again | Working directory of the app, subfolder `plugins`. With Internal Storage (default) you cannot reach it with a file manager. With External Storage: `Android/data/de.wellenvogel.avnav.main/files/plugins` | yes |
| Raspberry Pi with AvNav image | In a browser on a device connected to the Pi, for example `http://<ip-of-the-pi>:8080`, or in Firefox on the Pi's screen. The zip must be on the device on which that browser runs. | Refresh the page | `/home/pi/avnav/data/plugins` | no |
| Raspberry Pi with OpenPlotter | Same: browser to the Pi, default port 8080 | Refresh the page | AvNav data folder (the folder with `avnav_server.xml`), subfolder `plugins` | no |
| Linux (package, `avnavservice`) | Browser on the same computer (`http://localhost:8080`) or on another device in the network | Refresh the page | `~/avnav/plugins` | no |
| Windows (`avnavservice`) | Browser; the AvNav icon in the system tray → **Open** opens it | Refresh the page | `C:\Users\<name>\AvNav\plugins` (the AvNav folder in your user profile) | no |

**And "AvNav in the browser"?** That is not a separate platform. A browser always shows the AvNav of a server: a Raspberry Pi, a Linux or Windows computer. You install the plugin once on that server, and after that every browser connected to the server gets it automatically: phone, tablet, laptop or the screen on board. You do not need to install anything per device.

- **Layouts are on the server.** With a Pi, Linux or Windows your layout is stored on that computer. Every device that chooses that layout gets the same scale bar. On Android the layout is in the app.
- **Display Settings are stored per device.** Switch off Show ScaleLine on every device or in every browser where you do not want to see the old scale, or load the settings saved on the server there via **Display Settings** → **Load**.
- **Manual installation** (Pi, Linux, Windows, or Android with External Storage) is also possible: unzip the zip into the `plugins` folder above, so that `plugins/scalebar-double-uom/plugin.mjs` exists, and restart AvNav. Uploading via Plugins → Upload is easier and does the same.
- **Debian packages** (system plugins) are not needed. They are meant for plugins with Python code.

Source: the AvNav documentation on [plugins](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/plugins.md), [Android](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/android.md), [Raspberry Pi](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/raspberry.md), [Linux](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/linux.md) and [Windows](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/windows.md). See something odd on a platform? Report it, see **Questions and feedback**.

## All widget settings

The settings are in the widget's window. During installation you get there in step 6: **On Map** → **Add** → at **New Widget** choose **ScaleBar_km_m_nm_yd**. Later you get there via **Menu** → **Layouts** → **Edit** → **On Map** → tap **ScaleBar_km_m_nm_yd** in the list; see below under **Changing settings later**. Each widget on the chart has its own values, which are saved in your layout. They are not under User Apps in the menu: this plugin has no page of its own there.

| Setting (in AvNav) | Values | Default | What it does |
| --- | --- | --- | --- |
| Bars | km/m + nm/yd, km/m only, nm/yd only | both | Which bars you see. With both, metric is on top and nautical below. |
| Position | auto, bottom left, bottom right, top left, top right | auto | The corner of the chart. With auto the bar is at the bottom left, to the right of the left widget panel and above the bottom row of widgets. |
| Side distance (px) | number | 10 | The distance to the left or right edge. With auto it is the extra distance to the left panel. |
| Top/bottom distance (px) | number | 10 | The distance to the top or bottom edge. With auto it is the extra distance above the bottom widgets. |
| Max bar length (px) | number, at least 60 | 180 | The maximum length of the longest bar on the screen in pixels. The actual length is between about 40% and 100% of this, because the plugin always chooses a round scale distance. |
| Switch km to m at (m) | number | 999 | The top bar shows metres as long as it is not longer than this number of metres. With 999 it switches to km from 1 km. |
| Switch nm to yd/ft below (nm) | decimal number | 0.1 | The bottom bar shows yards or feet when it is shorter than this number of nautical miles. 0.1 nm is about 200 yd; that is also one cable. |
| Small nautical unit | yards (yd), feet (ft) | yd | The unit of the bottom bar below the switch value. |
| Color | colour picker | black | The colour of the bars and text in daytime. In night mode AvNav uses red. |
| Bar thickness (px) | 1 to 20 | 3 | The thickness of each bar. |
| Font size (px) | number | 13 | The text size of the distances. |
| Over hidden buttons | on, off | on | Only for the right positions. On: when AvNav hides its buttons (Display Settings → auto hide buttons on NavPage), the bar moves right, over the place of the buttons. You can still tap there to bring the buttons back, because taps go through the bar. Off: the bar stays left of the button bar. With "float map behind buttons", visible buttons are always kept clear. |
| Background | transparent, box | transparent | Transparent: no background, with a thin light outline around text and bar. Box: a light, semi-transparent background. |

Widgets such as RTE or the clock can lie on top of the chart. With position auto the bar finds the free corner next to them by itself. With the other positions the distances count from the edge of the chart.

**Night mode** is not set in the widget. The bar follows AvNav's night mode automatically: red text and bar with a dark outline.

### Examples of units per zoom level

| Roughly | Top bar | Bottom bar |
| --- | --- | --- |
| Coastal overview | 0 · 25 · 50 km | 0 · 10 · 20 nm |
| Sailing area | 0 · 2.5 · 5 km | 0 · 1 · 2 nm |
| Harbour entrance | 0 · 250 · 500 m | 0 · 0.1 · 0.2 nm |
| Harbour | 0 · 50 · 100 m | 0 · 50 · 100 yd |
| Jetty | 0 · 5 · 10 m | 0 · 5 · 10 yd |

Is a bar so short that the middle number would overlap the other numbers? Then the plugin leaves that number out. The tick stays.

## Changing settings later

You change settings in the edit mode of your layout, and they take effect after saving.

1. Tap **Menu**, choose **Layouts** and tap **Edit**. Because your own `user.` layout is Current, you go straight into edit mode.
2. Tap **On Map** (not visible? Then on a small screen it is behind **More**).
3. Tap the line **ScaleBar_km_m_nm_yd** in the list.
4. Change the values and tap **Update**. Then tap **Ok**.
5. Tap **Finished** and confirm with **Ok**.

Tapping on the chart does not open the scale bar's window. That applies to all map widgets in AvNav: you can only reach them via **On Map**. You also cannot drag the bar with your finger. You set its place with Position, Side distance and Top/bottom distance.

Want to remove the bar? Open it the same way and tap **Delete**.

You only see the result after saving. Usually position auto is enough. If you choose a corner yourself, you sometimes have to adjust the distances a few times.

## Updating, disabling and removing

You upload a new version over the old one. Your layout and your settings are kept.

### Updating to a new version

1. Download the new zip from [Releases](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/releases) and put it on the device you upload from. The version number is in the file name, for example `avnav-scalebar-double-uom-1.0.1.zip`.
2. Tap **Menu**, choose **Plugins** and tap **Upload**. Choose the new zip.
3. AvNav reports "plugin … already exists" and asks "Update the existing plugin?". Tap **Ok**. The folder in the zip is always called `scalebar-double-uom`, so AvNav recognises it as the same plugin.
4. AvNav loads the new code automatically. Afterwards a small icon of a file with curly braces { } (the "reload icon") may appear at the top right of the title bar:

   ![Reload icon](plaatjes/icoon-herladen.png)

   With it AvNav tells you that plugin code has changed. If you tap it, AvNav asks whether you want to reload now ("Reload?"). That is recommended, but it does not have to be right away.

Check the version designation by tapping `user-scalebar-double-uom` on the Plugins page. The version is also in `plugin.json` in the zip.

The values in your layout remain valid after an update. Want to use the new default values of an update? Then remove the widget and add it again.

### Disabling temporarily

1. On the Plugins page, tap `user-scalebar-double-uom`.
2. Tap **Config** and disable the plugin.

The widget stays in your layout, but is not drawn as long as the plugin is disabled.

### Removing

1. First remove the widget from your layout: Layouts → Edit → On Map → ScaleBar_km_m_nm_yd → **Delete**. Then save with Finished → Ok.
2. On the Plugins page, tap `user-scalebar-double-uom` and choose **Delete**.
3. Want the old scale back? Switch Show ScaleLine on again in Display Settings → Map.

In the same window you can also download the plugin as a zip again, for example as a backup.

## Troubleshooting

Most problems are in the layout steps. Look up your situation in the table.

| What you see | Cause | Solution |
| --- | --- | --- |
| There are lots of system layouts. Which one should I edit? | You do not need to choose one. | Tap **Edit** in the button bar. It always works on the layout under **Current**. |
| Window "ReadOnly, select a new name" | Your current layout is a system layout. | Type a name of your own without a dot. AvNav makes a copy `user.<name>`. |
| What is "the red border around the chart"? | This is how AvNav shows that you are in edit mode. | The whole page becomes slightly smaller, with a red line around it and different buttons. That is normal. |
| I do not see an On Map button | You are not in edit mode, or the screen is too small and the button is behind **More**. | Go to **Menu** → **Layouts** → **Edit**. In edit mode **On Map** is at the bottom of the button bar, or behind **More**. |
| On Map is grey | No map widgets are available: the plugin is not loaded. | Check on the Plugins page whether `user-scalebar-double-uom` is listed and active. Otherwise restart the app. |
| Window shows "Panel" with a drop-down list | You tapped next to the chart instead of on On Map. | Tap **Cancel** and use **On Map**. There **Panel: overlay** is fixed. |
| ScaleBar_km_m_nm_yd is not in the list at New Widget | The plugin is not loaded or is disabled. | Check the Plugins page, enable the plugin via Config and restart the app. |
| I do not see the bar after adding it | The layout has not been saved yet. | Tap **Finished** → **Ok**. |
| Two scale bars | The built-in scale is still on. | Display Settings → Map → untick **Show ScaleLine**. |
| The bar lies over RTE, the clock or other widgets | The widgets lie on top of the chart. | Choose Position auto, or increase Side distance or Top/bottom distance. |
| Tapping the bar does nothing | Map widgets cannot be tapped or dragged. | Open the settings via **On Map** in edit mode. |
| The bar has disappeared | The AvNav setting Show User/Plugin objects is off. The bar follows that switch. | Switch Show User/Plugin objects on again in Display Settings → Map. In split mode the bar works in both halves, because each half is its own AvNav. |
| No Upload button or no zip support | Your AvNav is older than 20261102. | Update AvNav via the Play Store, or use `legacy/scalebar-user.js` (see below). |

### Older AvNav versions: user.js

Without zip plugins you can add the scale bar by pasting the contents of [`legacy/scalebar-user.js`](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/blob/main/legacy/scalebar-user.js) at the end of the file `user.js` and restarting AvNav. Then add the widget **ScaleBar_km_m_nm_yd** in the layout editor. Where you find `user.js` and how the layout editor works differs per old AvNav version; see the documentation of your version for that. This route has not been tested.

Do not use the plugin and user.js at the same time, otherwise you see two bars.

## Questions and feedback

Do you have a question, does something not work, or do you have an idea? Use the [Discussions](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/discussions) page of this plugin.

- **Reading** is possible for everyone, also without an account.
- **Asking a question or replying** is only possible with a (free) GitHub account. You can create one at [github.com/signup](https://github.com/signup).
- Mention in your message your AvNav version, your device (for example Android tablet or Raspberry Pi) and the version of the plugin. A screenshot helps a lot.

## Technical background and version history

The scale bar is an AvNav map widget. AvNav calls it on every redraw of the chart.

- **Measurement:** the plugin converts two points 100 pixels apart to latitude and longitude, and calculates the great-circle distance between them. If the chart is not rotated, it measures at the height of the bar. Otherwise it measures in the centre of the chart.
- **Round values:** the plugin chooses the largest value from the series 1, 2, 5 × 10ⁿ that fits within the maximum bar length. Conversion: 1 nm = 1852 m, 1 yd = 0.9144 m, 1 ft = 0.3048 m.
- **Display:** the bar is a small HTML element on top of the chart, not drawn into the chart itself. That keeps it horizontal when the chart rotates.
- **No scale number (1:xxxx):** such a number depends on the physical screen size, which the plugin cannot determine reliably. The bar itself is always correct.

### Versions

| Version | Changes |
| --- | --- |
| 1.1.0 (13 December 2026) | New setting Over hidden buttons. Right positions keep clear of buttons that lie over the map. |
| 1.0.0 (9 December 2026) | New names: plugin scalebar-double-uom, widget ScaleBar_km_m_nm_yd. English settings with help texts. Position auto next to the widget panels. Configurable switch to m and yd, colour and thickness. Follows the AvNav switch Show User/Plugin objects. |
| 20261208.3 | Transparent by default with a light outline; background setting; default offsetX 150 and offsetY 20. |
| 20261208.2 | Thin bars against each other; ticks at 0, halfway and at the end; km on top and nm below; yards as default. |
| 20261208 | First plugin version (zip). |

### License and source code

The plugin is licensed under the MIT license, © 2026 teesix. You may freely use, modify and distribute the code, as long as the copyright notice and the license text are kept. The software is provided without warranty. The full text is in [LICENSE](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/blob/main/LICENSE).

The source code, the build script and the releases are in this repository: [teesix/avnav-scalebar-double-uom-full-zoom](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom). New versions are under [Releases](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/releases).

### Sources

- [AvNav source code and new documentation (newDoc folder)](https://github.com/wellenvogel/avnav)
- [Release 20261102: zip plugins, also on Android](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/versions/20261102.md)
- [Plugins: installation and structure of a zip](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/plugins.md)
- [User JavaScript and map widgets](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/userjs.md)
- [Layouts and the layout editor](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/base/layout.md)
