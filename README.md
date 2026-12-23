# avnav-scalebar-double-uom-full-zoom

A zoom proof double scale bar for [AvNav](https://github.com/wellenvogel/avnav).

- **Top bar, metric:** km, switching to m when the bar is shorter than 1 km.
- **Bottom bar, nautical:** nm, switching to yards (or feet) below 0.1 nm.
- Always round distances (1, 2, 5, 10, 20, 50 ...), with ticks at 0, half and end.
- Measured again on every map redraw (pan, zoom, overzoom) at the height of the bar, so it is correct at every zoom level and latitude.
- Stays horizontal when the map rotates (course up).
- Transparent by default with a light halo; follows AvNav night mode.
- Position "auto" places the bar next to the widget panels that float over the map.

The built-in AvNav ScaleLine always stays in nm and shows values like 0.00 nm when zoomed in. This plugin replaces it.

| Name | Value |
| --- | --- |
| Plugin | `scalebar-double-uom` (shown in AvNav as `user-scalebar-double-uom`) |
| Widget | `ScaleBar_km_m_nm_yd` (map widget) |
| AvNav | 20261102 or newer for the zip plugin |

**Tested on Android only.** Raspberry Pi, Linux and Windows should work (JavaScript only, no Python) but have not been tested.

## Installation

1. Download `avnav-scalebar-double-uom-<version>.zip` from [Releases](../../releases), under assets.
2. AvNav main menu → **Plugins** → **Upload** → choose the zip.
3. Main menu → **Layouts** → **Edit**. This edits the layout under "Current". For a system layout AvNav asks for a new name first.
4. On the map page (edit mode): **On Map** (possibly under **More**) → **Add** → New Widget: **ScaleBar_km_m_nm_yd** → **Insert** → **Ok**.
5. **Finished** → **Ok** to save the layout.
6. Main menu → **Display Settings** → **Map** → uncheck **Show ScaleLine**.

To update, upload a newer zip over the old one.

**Same on every platform.** These steps are identical on Android (app), Raspberry Pi (AvNav image or OpenPlotter), Linux and Windows, with the same zip. The only difference is where you upload from:

| Platform | Upload from | Reload |
| --- | --- | --- |
| Android | the AvNav app itself, with the zip on the phone or tablet | restart the app if needed |
| Raspberry Pi, Linux, Windows | a browser connected to that AvNav server (e.g. `http://<ip>:8080`), with the zip on the device running the browser | refresh the page if needed |

"AvNav in the browser" is not a separate platform: install the plugin once on the server and every browser connected to it has it. Display Settings (step 6) are per device or browser. Plugin folders per platform: [manual](docs/MANUAL.md#installing-per-platform).

## Settings

| Setting | Default | Meaning |
| --- | --- | --- |
| Bars | km/m + nm/yd | Which bars to show |
| Position | auto | auto, bottom left, bottom right, top left, top right |
| Side distance (px) | 10 | Distance to the side edge (auto: extra distance to the left widget panel) |
| Top/bottom distance (px) | 10 | Distance to the top/bottom edge (auto: extra distance above the bottom widgets) |
| Max bar length in | px | Unit of the next setting: pixels, or percent of the map width |
| Max bar length | 180 | Maximum length of the longest bar (px; or 5 to 100 with %, e.g. 40 fits on a phone too) |
| Switch km to m at (m) | 999 | Top bar shows meters up to this length |
| Switch nm to yd/ft below (nm) | 0.1 | Bottom bar shows yd/ft below this length |
| Small nautical unit | yd | yd or ft |
| Color | black | Day color of bars and text (night mode uses red) |
| Bar thickness (px) | 3 | 1 to 20 |
| Font size (px) | 13 | Label size |
| Background | transparent | transparent (light halo) or box |

The bar is hidden while AvNav's "Show User/Plugin objects" (Display Settings → Map) is off.

## Older AvNav versions

[`legacy/scalebar-user.js`](legacy/scalebar-user.js) can be pasted at the end of `user.js` (Files → User → user.js → Edit). Then add the widget via the map widget button. Do not use it together with the zip plugin.

## Building

```sh
sh build.sh <version> [widgetName] [outdir] [pluginName]
# e.g.
sh build.sh 1.0.1
```

Creates `dist/avnav-scalebar-double-uom-<version>.zip`, `dist/plugin.mjs` and `dist/scalebar-user.js` from `src/scalebar-core.js`, and updates `legacy/scalebar-user.js`. Versions follow [semantic versioning](https://semver.org/); tag releases as `v<version>`.

Full manual: [English](docs/MANUAL.md) · [Nederlands](docs/HANDLEIDING.md) · [Deutsch](docs/HANDBUCH.md). Dutch quick guide: [README.nl.md](README.nl.md).

## License

MIT, see [LICENSE](LICENSE).
