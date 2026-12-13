# Handbuch zum Maßstabsleisten-Plugin für AvNav

Plugin-Version 1.1.0 · Handbuch v0.15 · 13. Dezember 2026

Dieses Handbuch gibt es auch auf Niederländisch (Nederlands) und Englisch (English). Alle Sprachversionen stehen im [docs-Ordner](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/tree/main/docs).

Die Bezeichnungen der AvNav-Oberfläche sind auf Englisch, so wie sie in der App erscheinen.

## Einleitung

Das Maßstabsleisten-Plugin zeichnet einen Maßstab auf die AvNav-Karte, der bei jeder Zoomstufe stimmt. Es funktioniert mit AvNav Release 20261102 und neuer. Es wurde unter Android getestet und sollte auch auf Raspberry Pi, Linux und Windows funktionieren (nicht getestet). Die Installation ist auf allen Plattformen gleich, siehe **Installation je Plattform**.

- **Oben: metrisch.** Entfernungen in km, und in m, sobald die Leiste kürzer als 1 km ist.
- **Unten: nautisch.** Entfernungen in sm (nm), und in Yards (yd), sobald die Leiste kürzer als 0,1 sm ist.
- **Immer runde Werte** (1, 2, 5, 10, 20, 50 ...). Nachkommastellen erscheinen nur, wo sie nötig sind, zum Beispiel 0,5 nm oder 2,5 km.
- **Teilstriche** bei 0, in der Mitte und am Ende jeder Leiste. Die Entfernungen stehen über der oberen und unter der unteren Leiste.
- **Bei jedem Neuzeichnen neu gemessen.** Beim Verschieben, Zoomen und Überzoomen misst das Plugin den Maßstab neu, auf Höhe der Leiste. So bleibt er auch in höheren Breiten korrekt.
- **Bleibt waagerecht**, auch wenn sich die Karte dreht (Kurs oben).
- **Standardmäßig transparent.** Text und Leisten haben einen dünnen hellen Rand, damit sie auf jeder Karte lesbar sind. Im Nachtmodus ist der Text rot mit einem dunklen Rand.

Der eingebaute Maßstab von AvNav (Show ScaleLine) bleibt immer in nm und zeigt beim starken Hineinzoomen Werte wie 0.00 nm. Dieses Plugin ersetzt ihn.

## Voraussetzungen und Dateien

Sie brauchen AvNav 20261102 oder neuer. Erst ab dieser Version lassen sich Plugins unter Android als Zip installieren. Ihre Version sehen Sie über **Menu** → Version and License.

| Datei | Zweck |
| --- | --- |
| `avnav-scalebar-double-uom-1.0.0.zip` | Das Plugin. Diese Datei laden Sie in AvNav hoch. Sie laden sie von der [Releases-Seite](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/releases) herunter, unter der Überschrift **Assets**. |
| [`legacy/scalebar-user.js`](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/blob/main/legacy/scalebar-user.js) | Nur für ältere AvNav-Versionen ohne Zip-Plugins (siehe Fehlerbehebung). |

Das Zip enthält einen Ordner, `scalebar-double-uom`, mit `plugin.mjs` (dem Code) und `plugin.json` (Version und Beschreibung). Entpacken Sie es nicht! Achten Sie auch darauf, dass Ihre Dateimanager-App es nicht entpackt (siehe **Schritt 1**). Legen Sie es auf das Gerät, von dem Sie hochladen: bei der Android-App das Telefon oder Tablet selbst, bei Pi, Linux oder Windows das Gerät, auf dem Sie den Browser verwenden. Siehe **Installation je Plattform**.

In AvNav heißt das Plugin `user-scalebar-double-uom`. Das Widget, das Sie auf die Karte setzen, heißt `ScaleBar_km_m_nm_yd`.

Plugins unter Android dürfen nur JavaScript und CSS enthalten, kein Python, weil es unter Android keinen Python-Server gibt. Dieses Plugin verwendet nur JavaScript.

## Schnellinstallation

Für alle, die AvNav schon kennen. Alle Schritte sind enthalten, ohne Erklärung. Wenn Sie wissen möchten, was Sie tun und warum, verwenden Sie die **ausführliche Installation**.

1. Laden Sie `avnav-scalebar-double-uom-1.0.0.zip` (oder die neuere Version) von der [Releases-Seite](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/releases) (unter **Assets**) auf das Gerät herunter, mit dem Sie AvNav verwenden. Entpacken Sie es nicht! Achten Sie auch darauf, dass Ihre Dateimanager-App es nicht entpackt.
2. **Menu** → **Plugins** → **Upload** → Zip auswählen.
3. **Menu** → **Layouts** → **Edit** (die Taste in der Tastenleiste).
   - Ist Current ein `system.`-Layout? Geben Sie einen eigenen Namen ohne Punkt ein, zum Beispiel `mein_layout`, und tippen Sie auf **Ok**. AvNav legt die Kopie `user.mein_layout` an.
   - Ist Current schon ein `user.`-Layout? Dann fragt AvNav nichts und die Maßstabsleiste wird direkt zu diesem Layout hinzugefügt. Möchten Sie ein anderes Layout verwenden, tippen Sie es zuerst in der Liste an und aktivieren Sie es.
4. Sie sind jetzt auf dem Navigationsbildschirm im Bearbeitungsmodus (roter Rand). Tippen Sie auf **On Map** → **Add**.
5. Wählen Sie bei **New Widget** **ScaleBar_km_m_nm_yd** → **Insert** → **Ok**.
6. Tippen Sie auf **Finished** → **Ok**. Die Maßstabsleiste erscheint.
7. **Menu** → **Display Settings** → **Map** → Haken bei **Show ScaleLine** entfernen → **Ok**.
8. Tippen Sie oben rechts auf das rote Symbol und dann auf **Ok**, um die geänderten Einstellungen auf dem Server zu speichern. Sie sehen „settings saved“.

## Ausführliche Installation mit Erklärung

Diese Erklärung ist für alle, die noch nie ein Plugin in AvNav installiert haben. Bei jedem Schritt steht, was Sie sehen und warum Sie es tun. Die Bilder wurden auf einem Android-Tablet aufgenommen; auf einem Telefon oder im Browser sehen die Bildschirme gleich aus, nur anders angeordnet. Rechnen Sie mit 10 Minuten.

Kommen Sie nicht weiter? Kein Problem. Bitten Sie einen KI-Assistenten um Hilfe; Gemini und die kostenlosen Versionen von ChatGPT und Claude können das gut. Sie können auch eine Frage in den **Discussions** stellen.

### Vorab: vier Begriffe

- **Navigationsbildschirm.** Der Hauptbildschirm mit der Karte, mit dem AvNav startet. Im AvNav-Menü heißt er **Navigation**, in der englischen AvNav-Dokumentation „Navigation page“.
- **Menu.** Die Taste **Menu** oben rechts auf dem Navigationsbildschirm, in der Tastenleiste, öffnet ein ausklappbares Menü mit unter anderem **Display Settings**, **Layouts** und **Plugins**.
- **Tastenleiste.** Die Spalte mit Tasten am rechten Bildschirmrand. Welche Tasten darin stehen, ist je Seite verschieden.
- **Widget.** Ein kleines Fenster mit Daten oder einer Zeichnung, zum Beispiel die Geschwindigkeit, die Uhr oder diese Maßstabsleiste. Welche Widgets Sie sehen und wo sie stehen, legt das Layout fest.

### Schritt 1: das Zip auf Ihr Gerät holen

AvNav installiert ein Plugin aus einer Zip-Datei. Diese Datei muss auf dem Gerät liegen, mit dem Sie AvNav verwenden.

1. Öffnen Sie auf diesem Gerät die Releases-Seite dieses Plugins:
   https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/releases
2. Schauen Sie bei der obersten Version auf der Seite (das ist die neueste, auch wenn dort „Pre-release“ steht) unter der Überschrift **Assets** und tippen Sie auf `avnav-scalebar-double-uom-1.0.0.zip` (oder die neuere Version).

   ![Releases-Seite mit dem Zip unter Assets](plaatjes/S00a-releases-assets.png)

3. Der Browser fragt, wo die Datei gespeichert werden soll. Lassen Sie **Downloads** ausgewählt und tippen Sie auf **Download**.

   ![Herunterladen nach Downloads](plaatjes/S00b-downloaden.png)

4. Entpacken Sie es nicht! AvNav möchte das Zip selbst. Achten Sie auch darauf, dass Ihre Dateimanager-App es nicht entpackt.

**Laden Sie das Zip am besten direkt auf dem Gerät selbst von GitHub herunter**, wie oben. Das funktioniert unter Android problemlos: Das Zip landet unverändert in Downloads.

**Vorsicht bei anderen Wegen.** Schicken Sie das Zip zum Beispiel per E-Mail an Ihr Tablet, kann Android oder die Mail-App es entpacken, sobald Sie den Anhang öffnen. Auch Files by Google entpackt das Zip, wenn Sie es antippen und **Extract** wählen; ist das Kästchen **Delete ZIP file** angehakt, ist das Zip danach weg. Dann bleibt nur ein Ordner übrig, mit dem AvNav nichts anfangen kann.

- Tippen Sie das Zip in der Dateimanager-App also nicht an. Beim Hochladen in Schritt 2 wählen Sie es direkt aus AvNav heraus.
- Wurde das Zip trotzdem entpackt oder ist es verschwunden? Laden Sie es erneut von der Releases-Seite herunter.
- Entpackt Ihre Dateimanager-App das Zip immer wieder? Installieren Sie eine andere, zum Beispiel *Material Files* (kostenlos, ohne Werbung, im Play Store). Sie entpackt nichts, solange Sie nicht darum bitten.

Verwenden Sie AvNav auf einem Raspberry Pi, unter Linux oder Windows über einen Browser? Dann laden Sie das Zip auf dem Gerät herunter, auf dem dieser Browser läuft, nicht auf dem Pi selbst. Siehe **Installation je Plattform**.

### Schritt 2: das Plugin hochladen

1. Tippen Sie auf dem Navigationsbildschirm oben rechts auf **Menu**.

   ![Navigationsbildschirm mit der Taste Menu oben rechts](plaatjes/S01a-kaart-menu-knop.jpg)

2. Das Menü klappt auf. Tippen Sie auf **Plugins**.

   ![Menü mit Plugins unten](plaatjes/S01b-menu-plugins.jpg)

3. Sie sehen die Liste der Plugins, die bereits installiert sind. Tippen Sie in der Tastenleiste auf **Upload**.

   ![Plugins-Seite mit der Taste Upload](plaatjes/S02-plugins-upload.png)

4. Das Fenster zur Dateiauswahl öffnet sich. Gehen Sie zu **Downloads** und tippen Sie auf `avnav-scalebar-double-uom-1.0.0.zip` (oder die neuere Version).

   ![Datei in Downloads auswählen](plaatjes/S03-bestand-kiezen.png)

5. Nach einigen Sekunden steht `user-scalebar-double-uom` in der Liste, mit einem grünen Punkt und **running**. Das Präfix `user-` zeigt, dass Sie das Plugin selbst hinzugefügt haben und dass es kein Standardbestandteil von AvNav ist.

   ![Plugins-Seite mit user-scalebar-double-uom running](plaatjes/S04-plugin-running.png)

AvNav lädt das Plugin direkt nach dem Hochladen; ein Neuladen ist nicht nötig. Nur wenn die Maßstabsleiste später nicht in der Liste der Widgets steht (Schritt 6), starten Sie die App neu (Android) oder laden die Seite neu (Browser).

Das Plugin ist jetzt installiert, aber auf der Karte sehen Sie noch nichts. Die Maßstabsleiste ist ein Widget, und ein Widget erscheint erst auf der Karte, wenn Sie es Ihrem Layout hinzufügen. Das tun Sie in den nächsten Schritten.

### Schritt 3: Was ist ein Layout?

Ein **Layout** ist die Anordnung Ihrer Bildschirme, zum Beispiel welche Widgets Sie sehen und wo. Denken Sie an das Panel links mit Position und Kurs, die Leiste unten mit Geschwindigkeit und Uhrzeit und die Dinge, die auf der Karte liegen, wie gleich die Maßstabsleiste. Ein Layout gilt für den Navigationsbildschirm und für die Dashboard-Seiten.

Sie können mehrere Layouts haben und auch neue anlegen, aber je Gerät verwenden Sie immer eines. Es heißt das **Current**-Layout. Ein Telefon und ein Tablet können jeweils ein anderes Layout verwenden.

Am Anfang des Namens sehen Sie, was für ein Layout es ist:

| Beginnt mit | Was es ist | Können Sie es bearbeiten? |
| --- | --- | --- |
| `system.` | Wird mit AvNav geliefert, zum Beispiel `system.default`. | Nein. AvNav legt beim Bearbeiten eine Kopie an. |
| `plugin.` | Wird mit einem Plugin geliefert. | Nein. |
| `user.` | Ihr eigenes Layout, zum Beispiel `user.mein_eigenes_layout` oder `user.test_layout_1`. | Ja. |

Wo wird ein Layout gespeichert? Es gibt zwei Teile:

- **Das Layout selbst** (welche Widgets wo stehen) wird auf dem AvNav-Server gespeichert: bei Raspberry Pi, Linux oder Windows auf diesem Computer, bei der Android-App in der App selbst.
- **Welches Layout ein Gerät verwendet**, wird auf dem Gerät selbst gespeichert: im Browser oder in der AvNav-App unter Android. Ein Telefon und ein Tablet, die mit demselben Pi verbunden sind, können also jeweils ein anderes Layout wählen. Auch zwei verschiedene Browser auf demselben Computer merken sich das getrennt.

Wählen zwei Geräte dasselbe Layout, bekommen sie dieselbe Anordnung. Ändern Sie das Layout auf einem Gerät, sieht das andere Gerät die Änderung erst, nachdem Sie AvNav dort neu laden oder das Layout erneut wählen.

Wichtig zu merken: **AvNav bearbeitet immer das Current-Layout.**

- Haben Sie noch nie ein eigenes Layout angelegt, steht unter Current ein `system.`-Layout. Dann müssen Sie in der Liste nichts auswählen: Bei **Edit** legt AvNav für Sie eine eigene Kopie an.
- Haben Sie schon eigene `user.`-Layouts, zum Beispiel für verschiedene Zwecke? Dann wählen Sie zuerst in der Liste das Layout, zu dem Sie die Maßstabsleiste hinzufügen möchten, damit es Current wird.
- Beide Möglichkeiten werden unten ausführlich erklärt.

### Schritt 4: die Seite Layouts öffnen

1. Tippen Sie auf **Menu** und wählen Sie **Layouts**.

   ![Menü mit Layouts](plaatjes/S05a-menu-layouts.png)

2. Sie sehen zwei Teile:
   - Oben, unter **Current**, eine Zeile: das Layout, das dieses Gerät jetzt verwendet. Nach einer Neuinstallation ist das meist `system.default`.
   - Darunter, unter **Layouts**, eine Liste aller anderen Layouts. Die brauchen Sie nur, wenn Sie schon eigene Layouts haben (sie beginnen mit `user.`) und eines davon verwenden möchten, um das Plugin hinzuzufügen.

   ![Seite Layouts mit Current und der Taste Edit](plaatjes/S05b-layouts-pagina.png)

3. Tippen Sie ein Layout in der Liste an, öffnet sich ein Fenster, in dem Sie es aktivieren können. Erst nach **Activate** wird es Current. Wie das geht, sehen Sie in Fall B in Schritt 5.

### Schritt 5: das Layout bearbeiten

Tippen Sie in der Tastenleiste auf **Edit**. Was jetzt passiert, hängt vom Layout unter Current ab.

**Fall A: Current ist ein `system.`-Layout (zum Beispiel `system.default`).**
Dieses sollen Sie nicht ändern. AvNav legt deshalb eine Kopie an, die Ihnen gehört.

1. Ein Fenster „ReadOnly, select a new name“ erscheint. Vor dem Feld steht schon `user.`. Geben Sie einen Namen ohne Punkt ein, zum Beispiel `mein_layout`, `Peter` oder `test_scalebar`.

   ![Fenster ReadOnly, select a new name](plaatjes/S06-readonly-nieuwe-naam.png)

2. Tippen Sie auf **Ok**. Der Bildschirm springt zum Navigationsbildschirm im Bearbeitungsmodus. AvNav hat das Layout `user.mein_layout` angelegt, oder den Namen, den Sie eingegeben haben. Es ist eine exakte Kopie des System-Layouts und wird sofort zum Current-Layout.

**Fall B: Current ist schon ein `user.`-Layout (zum Beispiel `user.mein_layout`).**
Dann fragt AvNav nichts und die Maßstabsleiste wird direkt zu diesem Layout hinzugefügt. Beachten Sie:

- Was Sie hinzufügen, kommt in dieses Layout. Verwenden andere Geräte dasselbe Layout (zum Beispiel ein zweites Tablet am selben Pi), sehen sie die Maßstabsleiste auch, sobald sie AvNav neu laden.
- Möchten Sie Ihr bestehendes Layout lieber unverändert lassen und ein neues aufbauen, ausgehend von einem System-Layout? Dann wählen Sie zuerst ein `system.`-Layout in der Liste, aktivieren es, damit es Current wird, und tippen auf **Edit**. Sie landen dann in Fall A und legen ein neues eigenes Layout mit eigenem Namen an, auf Basis des System-Layouts, das Sie zu Current gemacht haben.
- Möchten Sie doch ein bestehendes `user.`-Layout verwenden, um die Maßstabsleiste hinzuzufügen, sorgen Sie dafür, dass es unter Current steht. Steht es dort noch nicht, sondern in der Liste darunter, gehen Sie so vor:

  1. Suchen Sie das Layout in der Liste. Im Beispiel steht `user.mijn_andere_layout` unter Current, und wir möchten `user.mijn_bestaande_layout` verwenden.

     ![Seite Layouts mit einem user-Layout unter Current](plaatjes/S05c-user-layout-in-lijst.png)

  2. Tippen Sie das Layout an. Ein Fenster öffnet sich mit unter anderem **Delete**, **Rename**, **Copy**, **Download** und **Activate**. Tippen Sie auf **Activate**. (**Cancel** schließt das Fenster, ohne etwas zu ändern.)

     ![Layout-Fenster mit der Taste Activate](plaatjes/S05d-layout-popup-activate.png)

  3. Das Layout steht jetzt unter Current. Tippen Sie dann auf **Edit**.

     ![Das gewählte Layout steht unter Current](plaatjes/S05e-user-layout-current.png)

  4. Der Bildschirm springt zum Navigationsbildschirm im Bearbeitungsmodus.

**Woran erkennen Sie, dass Sie im Bearbeitungsmodus des Navigationsbildschirms sind?**
Die Seite ist etwas kleiner, es gibt einen roten Rand darum und die Tastenleiste hat andere Tasten, wie **Finished**, **Undo**, **Config** und **On Map**. Solange der rote Rand da ist, bearbeiten Sie das Layout.

### Schritt 6: die Maßstabsleiste auf die Karte setzen

Widgets können an zwei Arten von Stellen stehen: in den Panels um die Karte herum oder auf der Karte. Die Maßstabsleiste liegt auf der Karte. Solche Widgets heißen **Map Widgets**, und Sie fügen sie über **On Map** hinzu.

1. Tippen Sie in der Tastenleiste auf **On Map** (unten; nicht zu sehen? Dann steht sie auf einem kleinen Bildschirm hinter **More**) **(1)**. Das Fenster **Map Widgets** öffnet sich. Es zeigt die Map Widgets, die schon in Ihrem Layout sind; die Liste kann leer sein. Tippen Sie auf **Add** **(2)**.

   ![Bearbeitungsmodus mit rotem Rand und dem Fenster Map Widgets](plaatjes/S07-bewerkmodus-map-widgets.jpg)

2. Das Fenster **Select Widget** öffnet sich. Bei **Panel** steht **overlay**: auf der Karte. Das ist fest und richtig. Tippen Sie neben **New Widget** auf **-Select Widget-**.

   ![Select Widget mit Panel overlay](plaatjes/S08-select-widget-overlay.jpg)

3. Wählen Sie **ScaleBar_km_m_nm_yd** aus der Liste.

   ![Liste New Widget mit ScaleBar_km_m_nm_yd](plaatjes/S09a-new-widget-lijst.jpg)

4. Das Fenster zeigt jetzt die Einstellungen der Maßstabsleiste. Die Standardwerte passen vorerst. Möchten Sie etwas ändern, zum Beispiel Größe oder Position: Was die Einstellungen bewirken, steht im Kapitel **Alle Widget-Einstellungen**. Tippen Sie auf **Insert**.

   ![Einstellungen der Maßstabsleiste mit der Taste Insert](plaatjes/S09b-widget-instellingen-insert.jpg)

5. Sie sind zurück im Fenster **Map Widgets**, mit `ScaleBar_km_m_nm_yd` in der Liste. Tippen Sie auf **Ok**.

   ![Map Widgets mit der Maßstabsleiste in der Liste](plaatjes/S09c-map-widgets-ok.jpg)

### Schritt 7: das Layout speichern

Die Maßstabsleiste steht schon unten links auf der Karte, aber das Layout ist noch nicht gespeichert.

1. Tippen Sie in der Tastenleiste auf **Finished** (oben, mit rotem Rand).

   ![Bearbeitungsmodus mit der Maßstabsleiste und der Taste Finished](plaatjes/S10a-finished.jpg)

2. Das Fenster **Save Layout Changes?** zeigt den Namen Ihres Layouts. Tippen Sie auf **Ok**. (**Discard changes** verwirft alles, was Sie in dieser Bearbeitungssitzung getan haben.)

   ![Fenster Save Layout Changes](plaatjes/S10b-save-layout-changes.jpg)

3. Der rote Rand verschwindet. Unten links steht die neue Maßstabsleiste (km/m oben, nm darunter). In der Mitte unten ist noch der alte Maßstab von AvNav zu sehen; den schalten Sie in Schritt 8 aus.

   ![Karte mit dem neuen und dem alten Maßstab](plaatjes/S10c-resultaat-twee-schalen.jpg)

### Schritt 8: den alten Maßstab von AvNav ausschalten

AvNav hat einen eigenen Maßstab. Er zeigt immer Seemeilen und beim starken Hineinzoomen Werte wie 0.00 nm. Schalten Sie ihn aus, sonst sehen Sie zwei Maßstäbe.

1. Tippen Sie auf **Menu** und wählen Sie **Display Settings**.

   ![Menü mit Display Settings](plaatjes/S11a-menu-display-settings.jpg)

2. Links stehen die **Settings Groups**. Tippen Sie auf **Map**.

   ![Display Settings mit den Gruppen](plaatjes/S11b-settings-groepen.png)

3. Das Fenster **Map** öffnet sich. **Show ScaleLine** ist angehakt.

   ![Map-Einstellungen mit Show ScaleLine an](plaatjes/S11c-map-scaleline-aan.png)

4. Entfernen Sie den Haken bei **Show ScaleLine** **(1)** und tippen Sie auf **Ok** **(2)**.

   ![Map-Einstellungen mit Show ScaleLine aus](plaatjes/S11d-map-scaleline-uit.png)

Display Settings werden auf dem Gerät selbst gespeichert: im Browser oder in der AvNav-App unter Android. In Schritt 9 speichern Sie sie auch auf dem Server; auf einem anderen Gerät können Sie sie dann über **Display Settings** → **Load** laden. Sonst wiederholen Sie diesen Schritt auf jedem Gerät.

### Schritt 9: die Einstellungen auf dem Server speichern

1. Zurück auf der Karte ist nur noch die neue Maßstabsleiste übrig. Oben rechts sehen Sie ein rotes Symbol. Es bedeutet, dass es Änderungen in den Einstellungen gibt, die noch nicht auf dem Server gespeichert sind. Tippen Sie darauf.

   ![Karte mit nur der neuen Maßstabsleiste und dem roten Symbol](plaatjes/S12a-rood-icoon.jpg)

2. Das Fenster „Settings are changed, select name to save to server“ zeigt einen Namen, der mit `user.settings-` beginnt. Tippen Sie auf **Ok**, um die Änderungen in diesen user.settings zu speichern.

   ![Fenster zum Speichern der Einstellungen auf dem Server](plaatjes/S12b-settings-opslaan-server.jpg)

3. Sie sehen „settings saved“. Das rote Symbol ist verschwunden.

   ![Meldung settings saved](plaatjes/S12c-settings-saved.jpg)

Fertig. Möchten Sie später etwas an der Maßstabsleiste ändern, siehe **Einstellungen später ändern**.

## Installation je Plattform

**Die Installation ist auf jeder Plattform gleich:** **Menu** → **Plugins** → **Upload** → Zip auswählen. Es gibt ein Zip für alle Plattformen, weil das Plugin nur JavaScript enthält (kein Python). Auch die Schritte danach (eigenes Layout, Widget auf die Karte, speichern, alten Maßstab aus) sind überall gleich. Der einzige Unterschied ist, von welchem Gerät Sie hochladen.

| Plattform | Wo Sie hochladen | Neu laden, wenn das Widget fehlt | Ordner, in den AvNav das Plugin legt | Getestet |
| --- | --- | --- | --- | --- |
| Android (AvNav-App) | In der App selbst. Legen Sie das Zip zuerst auf das Telefon oder Tablet, zum Beispiel in Downloads. | App beenden und neu starten | Arbeitsverzeichnis der App, Unterordner `plugins`. Bei Internal Storage (Standard) kommt ein Dateimanager nicht heran. Bei External Storage: `Android/data/de.wellenvogel.avnav.main/files/plugins` | ja |
| Raspberry Pi mit AvNav-Image | In einem Browser auf einem Gerät, das mit dem Pi verbunden ist, zum Beispiel `http://<IP-des-Pi>:8080`, oder in Firefox auf dem Bildschirm des Pi. Das Zip muss auf dem Gerät liegen, auf dem dieser Browser läuft. | Seite neu laden | `/home/pi/avnav/data/plugins` | nein |
| Raspberry Pi mit OpenPlotter | Ebenso: Browser zum Pi, Standardport 8080 | Seite neu laden | AvNav-Datenverzeichnis (der Ordner mit `avnav_server.xml`), Unterordner `plugins` | nein |
| Linux (Paket, `avnavservice`) | Browser auf demselben Computer (`http://localhost:8080`) oder auf einem anderen Gerät im Netzwerk | Seite neu laden | `~/avnav/plugins` | nein |
| Windows (`avnavservice`) | Browser; das AvNav-Symbol im Infobereich → **Open** öffnet ihn | Seite neu laden | `C:\Users\<Name>\AvNav\plugins` (der Ordner AvNav in Ihrem Benutzerprofil) | nein |

**Und „AvNav im Browser“?** Das ist keine eigene Plattform. Ein Browser zeigt immer das AvNav eines Servers: eines Raspberry Pi, eines Linux- oder Windows-Computers. Sie installieren das Plugin einmal auf diesem Server, und danach bekommt es jeder Browser, der mit dem Server verbunden ist, automatisch: Telefon, Tablet, Laptop oder der Bildschirm an Bord. Pro Gerät ist nichts zu installieren.

- **Layouts liegen auf dem Server.** Bei einem Pi, Linux oder Windows wird Ihr Layout auf diesem Computer gespeichert. Jedes Gerät, das dieses Layout wählt, bekommt dieselbe Maßstabsleiste. Unter Android liegt das Layout in der App.
- **Display Settings werden je Gerät gespeichert.** Entfernen Sie den Haken bei Show ScaleLine auf jedem Gerät oder in jedem Browser, in dem Sie den alten Maßstab nicht sehen möchten, oder laden Sie dort die auf dem Server gespeicherten Einstellungen über **Display Settings** → **Load**.
- **Manuelle Installation** (Pi, Linux, Windows oder Android mit External Storage) geht auch: Entpacken Sie das Zip in den obigen Ordner `plugins`, sodass `plugins/scalebar-double-uom/plugin.mjs` entsteht, und starten Sie AvNav neu. Das Hochladen über Plugins → Upload ist einfacher und bewirkt dasselbe.
- **Debian-Pakete** (System-Plugins) sind nicht nötig. Sie sind für Plugins mit Python-Code gedacht.

Quelle: die AvNav-Dokumentation zu [Plugins](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/plugins.md), [Android](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/android.md), [Raspberry Pi](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/raspberry.md), [Linux](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/linux.md) und [Windows](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/windows.md). Fällt Ihnen auf einer Plattform etwas auf? Melden Sie es, siehe **Fragen und Rückmeldungen**.

## Alle Widget-Einstellungen

Die Einstellungen stehen im Fenster des Widgets. Bei der Installation kommen Sie in Schritt 6 dorthin: **On Map** → **Add** → bei **New Widget** **ScaleBar_km_m_nm_yd** wählen. Später kommen Sie über **Menu** → **Layouts** → **Edit** → **On Map** → **ScaleBar_km_m_nm_yd** in der Liste antippen dorthin; siehe unten unter **Einstellungen später ändern**. Jedes Widget auf der Karte hat eigene Werte, die in Ihrem Layout gespeichert werden. Sie stehen nicht unter User Apps im Menü: Dieses Plugin hat dort keine eigene Seite.

| Einstellung (in AvNav) | Werte | Standard | Was sie bewirkt |
| --- | --- | --- | --- |
| Bars | km/m + nm/yd, km/m only, nm/yd only | beide | Welche Leisten Sie sehen. Bei beiden steht metrisch oben und nautisch darunter. |
| Position | auto, bottom left, bottom right, top left, top right | auto | Die Ecke der Karte. Bei auto steht die Leiste unten links, rechts neben dem linken Widget-Panel und über der unteren Widget-Reihe. |
| Side distance (px) | Zahl | 10 | Der Abstand zum linken oder rechten Rand. Bei auto ist es der zusätzliche Abstand zum linken Panel. |
| Top/bottom distance (px) | Zahl | 10 | Der Abstand zum oberen oder unteren Rand. Bei auto ist es der zusätzliche Abstand über den unteren Widgets. |
| Max bar length (px) | Zahl, mindestens 60 | 180 | Die maximale Länge der längsten Leiste auf dem Bildschirm in Pixeln. Die tatsächliche Länge liegt zwischen etwa 40 % und 100 % davon, weil das Plugin immer eine runde Maßstabsentfernung wählt. |
| Switch km to m at (m) | Zahl | 999 | Die obere Leiste zeigt Meter, solange sie nicht länger als diese Zahl Meter ist. Bei 999 wechselt sie ab 1 km zu km. |
| Switch nm to yd/ft below (nm) | Dezimalzahl | 0.1 | Die untere Leiste zeigt Yards oder Fuß, wenn sie kürzer als diese Zahl Seemeilen ist. 0,1 sm sind etwa 200 yd; das ist auch eine Kabellänge. |
| Small nautical unit | yards (yd), feet (ft) | yd | Die Einheit der unteren Leiste unterhalb des Umschaltwerts. |
| Color | Farbauswahl | schwarz | Die Farbe von Leisten und Text am Tag. Im Nachtmodus verwendet AvNav Rot. |
| Bar thickness (px) | 1 bis 20 | 3 | Die Dicke jeder Leiste. |
| Font size (px) | Zahl | 13 | Die Textgröße der Entfernungen. |
| Over hidden buttons | on, off | on | Nur für die rechten Positionen. On: Wenn AvNav die Knöpfe ausblendet (Display Settings → auto hide buttons on NavPage), rückt die Leiste nach rechts, über den Platz der Knöpfe. Sie können dort weiterhin tippen, um die Knöpfe zurückzuholen, denn Tipps gehen durch die Leiste hindurch. Off: Die Leiste bleibt links von der Knopfleiste. Mit „float map behind buttons“ bleiben sichtbare Knöpfe immer frei. |
| Background | transparent, box | transparent | Transparent: kein Hintergrund, mit einem dünnen hellen Rand um Text und Leiste. Box: ein heller, halbtransparenter Hintergrund. |

Widgets wie RTE oder die Uhr können auf der Karte liegen. Bei Position auto findet die Leiste die freie Ecke daneben von selbst. Bei den anderen Positionen zählen die Abstände vom Rand der Karte.

**Nachtmodus** wird nicht im Widget eingestellt. Die Leiste folgt automatisch dem Nachtmodus von AvNav: roter Text und rote Leiste mit dunklem Rand.

### Beispiele für Einheiten je Zoomstufe

| Ungefähr | Obere Leiste | Untere Leiste |
| --- | --- | --- |
| Küstenübersicht | 0 · 25 · 50 km | 0 · 10 · 20 nm |
| Segelrevier | 0 · 2,5 · 5 km | 0 · 1 · 2 nm |
| Hafeneinfahrt | 0 · 250 · 500 m | 0 · 0,1 · 0,2 nm |
| Hafen | 0 · 50 · 100 m | 0 · 50 · 100 yd |
| Steg | 0 · 5 · 10 m | 0 · 5 · 10 yd |

Ist eine Leiste so kurz, dass die mittlere Zahl die anderen Zahlen überdecken würde? Dann lässt das Plugin diese Zahl weg. Der Teilstrich bleibt.

## Einstellungen später ändern

Einstellungen ändern Sie im Bearbeitungsmodus Ihres Layouts, und sie wirken nach dem Speichern.

1. Tippen Sie auf **Menu**, wählen Sie **Layouts** und tippen Sie auf **Edit**. Weil Ihr eigenes `user.`-Layout Current ist, kommen Sie direkt in den Bearbeitungsmodus.
2. Tippen Sie auf **On Map** (nicht zu sehen? Dann steht sie auf einem kleinen Bildschirm hinter **More**).
3. Tippen Sie in der Liste auf die Zeile **ScaleBar_km_m_nm_yd**.
4. Ändern Sie die Werte und tippen Sie auf **Update**. Tippen Sie dann auf **Ok**.
5. Tippen Sie auf **Finished** und bestätigen Sie mit **Ok**.

Ein Tippen auf die Karte öffnet das Fenster der Maßstabsleiste nicht. Das gilt für alle Map Widgets in AvNav: Sie erreichen sie nur über **On Map**. Sie können die Leiste auch nicht mit dem Finger verschieben. Ihren Platz legen Sie mit Position, Side distance und Top/bottom distance fest.

Möchten Sie die Leiste entfernen? Öffnen Sie sie auf dieselbe Weise und tippen Sie auf **Delete**.

Das Ergebnis sehen Sie erst nach dem Speichern. Meist reicht Position auto. Wählen Sie selbst eine Ecke, müssen Sie die Abstände manchmal ein paar Mal anpassen.

## Aktualisieren, deaktivieren und entfernen

Eine neue Version laden Sie über die alte hoch. Ihr Layout und Ihre Einstellungen bleiben erhalten.

### Auf eine neue Version aktualisieren

1. Laden Sie das neue Zip von [Releases](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/releases) herunter und legen Sie es auf das Gerät, von dem Sie hochladen. Die Versionsnummer steht im Dateinamen, zum Beispiel `avnav-scalebar-double-uom-1.0.1.zip`.
2. Tippen Sie auf **Menu**, wählen Sie **Plugins** und tippen Sie auf **Upload**. Wählen Sie das neue Zip.
3. AvNav meldet „plugin … already exists“ und fragt „Update the existing plugin?“. Tippen Sie auf **Ok**. Der Ordner im Zip heißt immer `scalebar-double-uom`, daher erkennt AvNav es als dasselbe Plugin.
4. AvNav lädt den neuen Code automatisch. Danach kann oben rechts in der Titelleiste ein kleines Symbol einer Datei mit geschweiften Klammern { } erscheinen (das „Neuladen-Symbol“):

   ![Neuladen-Symbol](plaatjes/icoon-herladen.png)

   Damit zeigt AvNav an, dass sich Plugin-Code geändert hat. Tippen Sie darauf, fragt AvNav, ob Sie jetzt neu laden möchten („Reload?“). Das ist empfehlenswert, muss aber nicht sofort sein.

Prüfen Sie die Versionsangabe, indem Sie auf der Seite Plugins `user-scalebar-double-uom` antippen. Die Version steht auch in `plugin.json` im Zip.

Die Werte in Ihrem Layout bleiben nach einem Update gültig. Möchten Sie die neuen Standardwerte eines Updates verwenden? Dann entfernen Sie das Widget und fügen es erneut hinzu.

### Vorübergehend deaktivieren

1. Tippen Sie auf der Seite Plugins auf `user-scalebar-double-uom`.
2. Tippen Sie auf **Config** und deaktivieren Sie das Plugin.

Das Widget bleibt in Ihrem Layout, wird aber nicht gezeichnet, solange das Plugin deaktiviert ist.

### Entfernen

1. Entfernen Sie zuerst das Widget aus Ihrem Layout: Layouts → Edit → On Map → ScaleBar_km_m_nm_yd → **Delete**. Speichern Sie dann mit Finished → Ok.
2. Tippen Sie auf der Seite Plugins auf `user-scalebar-double-uom` und wählen Sie **Delete**.
3. Möchten Sie den alten Maßstab zurück? Setzen Sie den Haken bei Show ScaleLine in Display Settings → Map wieder.

Im selben Fenster können Sie das Plugin auch wieder als Zip herunterladen, zum Beispiel als Sicherung.

## Fehlerbehebung

Die meisten Probleme liegen bei den Layout-Schritten. Suchen Sie Ihre Situation in der Tabelle.

| Was Sie sehen | Ursache | Lösung |
| --- | --- | --- |
| Es gibt viele System-Layouts. Welches soll ich bearbeiten? | Sie müssen keines auswählen. | Tippen Sie in der Tastenleiste auf **Edit**. Das arbeitet immer mit dem Layout unter **Current**. |
| Fenster „ReadOnly, select a new name“ | Ihr aktuelles Layout ist ein System-Layout. | Geben Sie einen eigenen Namen ohne Punkt ein. AvNav legt eine Kopie `user.<Name>` an. |
| Was ist „der rote Rand um die Karte“? | So zeigt AvNav, dass Sie im Bearbeitungsmodus sind. | Die ganze Seite wird etwas kleiner, mit einer roten Linie darum und anderen Tasten. Das ist normal. |
| Ich sehe keine Taste On Map | Sie sind nicht im Bearbeitungsmodus, oder der Bildschirm ist zu klein und die Taste steht hinter **More**. | Gehen Sie zu **Menu** → **Layouts** → **Edit**. Im Bearbeitungsmodus steht **On Map** unten in der Tastenleiste oder hinter **More**. |
| On Map ist grau | Es sind keine Map Widgets verfügbar: Das Plugin ist nicht geladen. | Prüfen Sie auf der Seite Plugins, ob `user-scalebar-double-uom` aufgeführt und aktiv ist. Sonst starten Sie die App neu. |
| Das Fenster zeigt „Panel“ mit einer Auswahlliste | Sie haben neben die Karte getippt statt auf On Map. | Tippen Sie auf **Cancel** und verwenden Sie **On Map**. Dort ist **Panel: overlay** fest. |
| ScaleBar_km_m_nm_yd steht nicht in der Liste bei New Widget | Das Plugin ist nicht geladen oder deaktiviert. | Prüfen Sie die Seite Plugins, aktivieren Sie das Plugin über Config und starten Sie die App neu. |
| Ich sehe die Leiste nach dem Hinzufügen nicht | Das Layout ist noch nicht gespeichert. | Tippen Sie auf **Finished** → **Ok**. |
| Zwei Maßstabsleisten | Der eingebaute Maßstab ist noch an. | Display Settings → Map → Haken bei **Show ScaleLine** entfernen. |
| Die Leiste liegt über RTE, der Uhr oder anderen Widgets | Die Widgets liegen auf der Karte. | Wählen Sie Position auto, oder vergrößern Sie Side distance oder Top/bottom distance. |
| Ein Tippen auf die Leiste bewirkt nichts | Map Widgets lassen sich nicht antippen oder verschieben. | Öffnen Sie die Einstellungen über **On Map** im Bearbeitungsmodus. |
| Die Leiste ist verschwunden | Die AvNav-Einstellung Show User/Plugin objects ist aus. Die Leiste folgt diesem Schalter. | Schalten Sie Show User/Plugin objects in Display Settings → Map wieder ein. Im Split-Modus funktioniert die Leiste in beiden Hälften, weil jede Hälfte ein eigenes AvNav ist. |
| Keine Taste Upload oder keine Zip-Unterstützung | Ihr AvNav ist älter als 20261102. | Aktualisieren Sie AvNav über den Play Store oder verwenden Sie `legacy/scalebar-user.js` (siehe unten). |

### Ältere AvNav-Versionen: user.js

Ohne Zip-Plugins können Sie die Maßstabsleiste hinzufügen, indem Sie den Inhalt von [`legacy/scalebar-user.js`](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/blob/main/legacy/scalebar-user.js) ans Ende der Datei `user.js` einfügen und AvNav neu starten. Fügen Sie dann im Layout-Editor das Widget **ScaleBar_km_m_nm_yd** hinzu. Wo Sie `user.js` finden und wie der Layout-Editor funktioniert, ist je alter AvNav-Version verschieden; siehe dazu die Dokumentation Ihrer Version. Dieser Weg wurde nicht getestet.

Verwenden Sie Plugin und user.js nicht gleichzeitig, sonst sehen Sie zwei Leisten.

## Fragen und Rückmeldungen

Haben Sie eine Frage, funktioniert etwas nicht, oder haben Sie eine Idee? Nutzen Sie die Seite [Discussions](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/discussions) dieses Plugins.

- **Lesen** kann jeder, auch ohne Konto.
- **Eine Frage stellen oder antworten** geht nur mit einem (kostenlosen) GitHub-Konto. Sie können eines unter [github.com/signup](https://github.com/signup) anlegen.
- Nennen Sie in Ihrer Nachricht Ihre AvNav-Version, Ihr Gerät (zum Beispiel Android-Tablet oder Raspberry Pi) und die Version des Plugins. Ein Screenshot hilft sehr.

## Technischer Hintergrund und Versionsgeschichte

Die Maßstabsleiste ist ein AvNav-Map-Widget. AvNav ruft es bei jedem Neuzeichnen der Karte auf.

- **Messung:** Das Plugin rechnet zwei Punkte, die 100 Pixel auseinanderliegen, in Breite und Länge um und berechnet die Großkreisentfernung zwischen ihnen. Ist die Karte nicht gedreht, misst es auf Höhe der Leiste. Sonst misst es in der Kartenmitte.
- **Runde Werte:** Das Plugin wählt den größten Wert aus der Reihe 1, 2, 5 × 10ⁿ, der in die maximale Leistenlänge passt. Umrechnung: 1 sm = 1852 m, 1 yd = 0,9144 m, 1 ft = 0,3048 m.
- **Darstellung:** Die Leiste ist ein kleines HTML-Element auf der Karte, nicht in die Karte selbst gezeichnet. Dadurch bleibt sie waagerecht, wenn sich die Karte dreht.
- **Keine Maßstabszahl (1:xxxx):** Eine solche Zahl hängt von der physischen Bildschirmgröße ab, die das Plugin nicht zuverlässig ermitteln kann. Die Leiste selbst stimmt immer.

### Versionen

| Version | Änderungen |
| --- | --- |
| 1.1.0 (13. Dezember 2026) | Neue Einstellung Over hidden buttons. Rechte Positionen halten Knöpfe über der Karte frei. |
| 1.0.0 (9. Dezember 2026) | Neue Namen: Plugin scalebar-double-uom, Widget ScaleBar_km_m_nm_yd. Englische Einstellungen mit Hilfetexten. Position auto neben den Widget-Panels. Einstellbarer Wechsel zu m und yd, Farbe und Dicke. Folgt dem AvNav-Schalter Show User/Plugin objects. |
| 20261208.3 | Standardmäßig transparent mit hellem Rand; Einstellung Hintergrund; Standard offsetX 150 und offsetY 20. |
| 20261208.2 | Dünne Leisten aneinander; Teilstriche bei 0, in der Mitte und am Ende; km oben und nm darunter; Yards als Standard. |
| 20261208 | Erste Plugin-Version (Zip). |

### Lizenz und Quellcode

Das Plugin steht unter der MIT-Lizenz, © 2026 teesix. Sie dürfen den Code frei verwenden, ändern und weitergeben, solange der Urheberrechtshinweis und der Lizenztext erhalten bleiben. Die Software wird ohne Gewährleistung bereitgestellt. Den vollständigen Text finden Sie in [LICENSE](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/blob/main/LICENSE).

Der Quellcode, das Build-Skript und die Releases stehen in diesem Repository: [teesix/avnav-scalebar-double-uom-full-zoom](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom). Neue Versionen finden Sie unter [Releases](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/releases).

### Quellen

- [AvNav-Quellcode und neue Dokumentation (Ordner newDoc)](https://github.com/wellenvogel/avnav)
- [Release 20261102: Zip-Plugins, auch unter Android](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/versions/20261102.md)
- [Plugins: Installation und Aufbau eines Zips](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/plugins.md)
- [User-JavaScript und Map Widgets](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/userjs.md)
- [Layouts und der Layout-Editor](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/base/layout.md)
