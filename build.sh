#!/bin/sh
# builds plugin zip and user.js variant from scalebar-core.js
# usage: build.sh <version> [widgetName] [outdir] [pluginName]
set -e
VERSION=${1:?version}
WIDGET=${2:-ScaleBar_km_m_nm_yd}
PLUGIN=${4:-scalebar-double-uom}
OUT=$(cd "${3:-dist}" 2>/dev/null && pwd || (mkdir -p "${3:-dist}" && cd "${3:-dist}" && pwd))
SRC=$(dirname "$0")/src/scalebar-core.js
TMP=$(mktemp -d)
mkdir -p "$TMP/$PLUGIN"
sed "s/__WIDGET_NAME__/$WIDGET/g" "$SRC" > "$TMP/core.js"
{ cat "$TMP/core.js"; printf '\nexport default async (api) => {\n    registerScaleBar(api);\n};\n'; } > "$TMP/$PLUGIN/plugin.mjs"
cat > "$TMP/$PLUGIN/plugin.json" <<JSON
{
    "version": "$VERSION",
    "description": "Zoom proof scale bar: km/m on top, nm/yd below"
}
JSON
( cd "$TMP" && rm -f "$OUT/avnav-$PLUGIN-$VERSION.zip" && zip -qr "$OUT/avnav-$PLUGIN-$VERSION.zip" $PLUGIN )
{ printf '/* AvNav scalebar %s - paste at the end of user.js (only for AvNav versions without zip plugins) */\n(function () {\n' "$VERSION"; cat "$TMP/core.js"; printf '\nif (window.avnav && window.avnav.api) registerScaleBar(window.avnav.api);\n})();\n'; } > "$OUT/scalebar-user.js"
cp "$TMP/$PLUGIN/plugin.mjs" "$OUT/plugin.mjs"
mkdir -p "$(dirname "$0")/legacy" && cp "$OUT/scalebar-user.js" "$(dirname "$0")/legacy/scalebar-user.js"
rm -rf "$TMP"
