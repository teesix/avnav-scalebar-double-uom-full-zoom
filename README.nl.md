# Schaalbalk voor AvNav (Nederlands)

Zoombestendige dubbele schaalbalk voor AvNav: boven km/m, onder nm/yd. Getest op Android; Raspberry Pi, Linux en Windows niet getest.

De volledige handleiding, met alle instellingen, bijwerken en de licentie, staat in [docs/HANDLEIDING.md](docs/HANDLEIDING.md). Ook in het [Engels](docs/MANUAL.md) en [Duits](docs/HANDBUCH.md).

## Installeren

1. Download `avnav-scalebar-double-uom-<versie>.zip` bij [Releases](../../releases).
2. Hoofdmenu → **Plugins** → **Upload** → kies de zip.
3. Hoofdmenu → **Layouts** → **Edit**. Dit werkt op de layout onder "Current". Bij een system-layout vraagt AvNav eerst om een eigen naam.
4. Op de kaartpagina in bewerkmodus: **On Map** (eventueel via **More**) → **Add** → New Widget: **ScaleBar_km_m_nm_yd** → **Insert** → **Ok**.
5. **Finished** → **Ok**.
6. **Display Settings** → **Map** → vinkje **Show ScaleLine** uit.

Bijwerken: nieuwe zip uploaden over de oude heen.

## Problemen

| Wat je ziet | Oplossing |
| --- | --- |
| Geen knop On Map | Tik op **More**; zorg dat je in de bewerkmodus zit (Layouts → Edit) |
| On Map grijs of widget niet in de lijst | Controleer op de Plugins-pagina of `user-scalebar-double-uom` actief is; herstart de app |
| Venster toont Panel met een keuzelijst | Je tikte naast de kaart; gebruik **On Map** (Panel: overlay) |
| Twee schaalbalken | Display Settings → Map → Show ScaleLine uit |
| Balk ligt over widgets | Position auto, of verhoog Side distance / Top/bottom distance |
| Balk verdwenen | Display Settings → Map → Show User/Plugin objects aan |

De instellingen staan beschreven in [README.md](README.md#settings).

## Licentie

MIT, © 2026 teesix. Zie [LICENSE](LICENSE).
