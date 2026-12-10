# Maßstabsleisten-Plugin für AvNav – Handbuch

Version 1.0.0 · 9. Dezember 2026 · [Nederlands](HANDLEIDING.md) · [English](MANUAL.md)

## Einleitung

Das Maßstabsleisten-Plugin zeichnet einen Maßstab auf die AvNav-Karte, der bei jeder Zoomstufe stimmt. Es funktioniert mit AvNav Release 20261102 und neuer. Es wurde unter Android getestet und sollte auch auf Raspberry Pi, Linux und Windows funktionieren (nicht getestet). Die Installation ist auf allen Plattformen gleich, siehe [Installation je Plattform](#installation-je-plattform).

- **Oben: metrisch.** Entfernungen in km, und in m, sobald die Leiste kürzer als 1 km ist.
- **Unten: nautisch.** Entfernungen in sm (nm), und in Yards (yd), sobald die Leiste kürzer als 0,1 sm ist.
- **Immer runde Werte** (1, 2, 5, 10, 20, 50 ...). Nachkommastellen erscheinen nur, wo sie nötig sind, zum Beispiel 0,5 nm oder 2,5 km.
- **Teilstriche** bei 0, in der Mitte und am Ende jeder Leiste. Die Entfernungen stehen über der oberen und unter der unteren Leiste.
- **Bei jedem Neuzeichnen neu gemessen.** Beim Verschieben, Zoomen oder Überzoomen misst das Plugin den Maßstab auf Höhe der Leiste neu. So bleibt er auch in höheren Breiten korrekt.
- **Bleibt waagerecht**, auch wenn sich die Karte dreht (Kurs oben).
- **Standardmäßig transparent.** Text und Leisten haben einen dünnen hellen Rand, damit sie auf jeder Karte lesbar sind. Im Nachtmodus ist der Text rot mit einem dunklen Rand.

Der eingebaute Maßstab von AvNav (Show ScaleLine) bleibt immer in nm und zeigt beim Hineinzoomen Werte wie 0.00 nm. Dieses Plugin ersetzt ihn.

## Voraussetzungen und Dateien

Sie brauchen AvNav 20261102 oder neuer. Ab dieser Version lassen sich Plugins unter Android als Zip installieren. Ihre Version sehen Sie im Hauptmenü unter Version and License.

| Datei | Zweck |
| --- | --- |
| `avnav-scalebar-double-uom-1.0.0.zip` | Das Plugin. Diese Datei laden Sie in AvNav hoch. Download unter [Releases](../../../releases). |
| [`legacy/scalebar-user.js`](../legacy/scalebar-user.js) | Nur für ältere AvNav-Versionen ohne Zip-Plugins (siehe Fehlerbehebung). |

Das Zip enthält einen Ordner, `scalebar-double-uom`, mit `plugin.mjs` (dem Code) und `plugin.json` (Version und Beschreibung). Sie müssen das Zip nicht entpacken. Legen Sie es auf das Gerät, von dem Sie hochladen: bei der Android-App das Telefon oder Tablet selbst, bei Pi, Linux oder Windows das Gerät, dessen Browser Sie verwenden. Siehe [Installation je Plattform](#installation-je-plattform).

In AvNav heißt das Plugin `user-scalebar-double-uom`. Das Widget, das Sie auf die Karte setzen, heißt `ScaleBar_km_m_nm_yd`.

Plugins unter Android dürfen nur JavaScript und CSS enthalten, kein Python, weil es unter Android keinen Python-Server gibt. Dieses Plugin verwendet nur JavaScript.

## Installation je Plattform

**Die Installation ist auf jeder Plattform gleich:** Hauptmenü → **Plugins** → **Upload** → Zip auswählen. Es gibt ein Zip für alle Plattformen, weil das Plugin nur JavaScript enthält (kein Python). Auch die Schritte danach (eigenes Layout, Widget auf die Karte, speichern, alten Maßstab ausschalten) sind überall gleich. Es gibt nur zwei Unterschiede: von welchem Gerät Sie hochladen und wie Sie AvNav danach neu laden.

| Plattform | Wo Sie hochladen | Neu laden nach dem Hochladen | Ordner, in den AvNav das Plugin legt | Getestet |
| --- | --- | --- | --- | --- |
| Android (AvNav-App) | In der App selbst. Legen Sie das Zip zuerst auf das Telefon oder Tablet, zum Beispiel in Downloads. | App beenden und neu starten | Arbeitsverzeichnis der App, Unterordner `plugins`. Bei Internal Storage (Standard) kommt ein Dateimanager nicht heran. Bei External Storage: `Android/data/de.wellenvogel.avnav.main/files/plugins` | ja |
| Raspberry Pi mit AvNav-Image | In einem Browser auf einem Gerät, das mit dem Pi verbunden ist, zum Beispiel `http://<IP-des-Pi>:8080`, oder in Firefox auf dem Bildschirm des Pi. Das Zip muss auf dem Gerät liegen, auf dem dieser Browser läuft. | Seite neu laden | `/home/pi/avnav/data/plugins` | nein |
| Raspberry Pi mit OpenPlotter | Ebenso: Browser zum Pi, Standardport 8080 | Seite neu laden | AvNav-Datenverzeichnis (der Ordner mit `avnav_server.xml`), Unterordner `plugins` | nein |
| Linux (Paket, `avnavservice`) | Browser auf demselben Computer (`http://localhost:8080`) oder auf einem anderen Gerät im Netzwerk | Seite neu laden | `~/avnav/plugins` | nein |
| Windows (`avnavservice`) | Browser; das AvNav-Symbol im Infobereich → **Open** öffnet ihn | Seite neu laden | `C:\Users\<Name>\AvNav\plugins` (der Ordner AvNav in Ihrem Benutzerprofil) | nein |

**Und „AvNav im Browser“?** Das ist keine eigene Plattform. Ein Browser zeigt immer das AvNav eines Servers: eines Raspberry Pi, eines Linux- oder Windows-Computers. Sie installieren das Plugin einmal auf diesem Server, und jeder Browser, der damit verbunden ist, bekommt es automatisch: Telefon, Tablet, Laptop oder der Bildschirm an Bord. Pro Gerät ist nichts zu installieren.

- **Layouts werden auf dem Server gespeichert.** Bei einem Pi, Linux oder Windows wird Ihr Layout auf diesem Computer gespeichert. Jedes Gerät, das dieses Layout wählt, bekommt dieselbe Maßstabsleiste. Unter Android liegt das Layout in der App.
- **Display Settings gelten je Gerät.** Entfernen Sie den Haken bei Show ScaleLine auf jedem Gerät oder in jedem Browser, in dem Sie den alten Maßstab nicht möchten.
- **Manuelle Installation** (Pi, Linux, Windows oder Android mit External Storage) geht auch: Entpacken Sie das Zip in den obigen Ordner `plugins`, sodass `plugins/scalebar-double-uom/plugin.mjs` entsteht, und starten Sie AvNav neu. Das Hochladen über Plugins → Upload ist einfacher und bewirkt dasselbe.
- **Debian-Pakete** (System-Plugins) sind nicht nötig. Sie sind für Plugins mit Python-Code gedacht.

Quelle: die AvNav-Dokumentation zu [Plugins](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/plugins.md), [Android](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/android.md), [Raspberry Pi](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/raspberry.md), [Linux](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/linux.md) und [Windows](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/windows.md). Fällt Ihnen auf einer Plattform etwas auf? Melden Sie es bitte über [Issues](../../../issues).

## Installation Schritt für Schritt

Die Installation hat fünf Schritte: Plugin hochladen, eigenes Layout anlegen, Widget auf die Karte setzen, speichern und den alten Maßstab ausschalten. Das dauert etwa 5 Minuten.

Die Bezeichnungen der AvNav-Oberfläche sind auf Englisch, so wie sie in der App erscheinen.

### Schritt 1: Plugin hochladen

1. Öffnen Sie das Hauptmenü und wählen Sie **Plugins**.
2. Tippen Sie auf **Upload** und wählen Sie `avnav-scalebar-double-uom-1.0.0.zip`.
3. `user-scalebar-double-uom` erscheint in der Liste. AvNav lädt das Plugin automatisch. Steht das Widget später nicht in der Liste, starten Sie die App neu (Android) oder laden Sie die Seite im Browser neu (Pi, Linux, Windows).

### Schritt 2: eigenes Layout anlegen (einmalig)

AvNav liefert nur System-Layouts mit, und die können Sie nicht bearbeiten. Beim ersten Bearbeiten legt AvNav eine eigene Kopie an.

1. Öffnen Sie das Hauptmenü und wählen Sie **Layouts**.
2. Oben steht die Überschrift **Current** mit einer Zeile, zum Beispiel `system.default`. Das ist das Layout, das Sie gerade verwenden. Die lange Liste unter **Layouts** können Sie ignorieren.
3. Tippen Sie in der seitlichen Knopfleiste auf **Edit**. Tippen Sie nicht auf eine Zeile der Liste: **Edit** arbeitet immer mit dem Layout unter Current.
4. Ein Dialog „ReadOnly, select a new name“ erscheint. Vorne ist schon `user.` eingetragen. Geben Sie einen Namen ohne Punkt ein, zum Beispiel `meinboot`, und bestätigen Sie.
5. AvNav springt zur Kartenseite. Sie sind jetzt im Bearbeitungsmodus: Die Seite ist etwas kleiner, hat einen roten Rahmen und die Knöpfe an der Seite sind anders.

Ist Ihr eigenes `user.`-Layout schon Current? Dann fragt AvNav nicht nach einem Namen und Sie kommen direkt in den Bearbeitungsmodus.

### Schritt 3: Maßstabsleiste auf die Karte setzen

1. Tippen Sie in der Knopfleiste auf **On Map** („Map widgets“). Sehen Sie den Knopf nicht, tippen Sie zuerst auf **More**. Der Knopf steht dann im Zusatzmenü.
2. Der Dialog **Map Widgets** öffnet sich. Tippen Sie auf **Add**.
3. Oben steht **Panel: overlay**. Das ist richtig: overlay ist die Ebene über der Karte, und das lässt sich hier nicht ändern.
4. Tippen Sie auf das Feld **New Widget** und wählen Sie **ScaleBar_km_m_nm_yd**.
5. Passen Sie die Einstellungen nach Wunsch an. Sie werden im nächsten Kapitel erklärt, die Standardwerte passen.
6. Tippen Sie auf **Insert** und danach im Dialog Map Widgets auf **Ok**.

Können Sie bei Panel aus einer Liste wählen (left, bottomLeft, top ...)? Dann haben Sie neben die Karte getippt statt auf On Map. Tippen Sie auf **Cancel** und beginnen Sie wieder bei Punkt 1.

### Schritt 4: Layout speichern

1. Tippen Sie in der Knopfleiste auf **Finished** („Finish layout“).
2. Bestätigen Sie mit **Ok**. Das Layout ist gespeichert und sofort aktiv.

Die Maßstabsleiste erscheint erst nach dem Speichern.

### Schritt 5: eingebauten Maßstab ausschalten

1. Öffnen Sie das Hauptmenü und wählen Sie **Display Settings**.
2. Öffnen Sie die Gruppe **Map**.
3. Entfernen Sie den Haken bei **Show ScaleLine**.

Die Einstellung mapScaleBarText in derselben Gruppe gehört zur alten Leiste. Sie können sie lassen, wie sie ist.

## Alle Widget-Einstellungen

Die Einstellungen stehen im Widget-Dialog (On Map → Add, oder On Map → ScaleBar_km_m_nm_yd). Jedes Widget auf der Karte hat eigene Werte, die in Ihrem Layout gespeichert werden. Die Namen der Einstellungen sind in AvNav auf Englisch.

| Einstellung (in AvNav) | Werte | Standard | Wirkung |
| --- | --- | --- | --- |
| Bars | km/m + nm/yd, km/m only, nm/yd only | beide | Welche Leisten Sie sehen. Bei beiden steht metrisch oben und nautisch unten. |
| Position | auto, bottom left, bottom right, top left, top right | auto | Die Ecke der Karte. Bei auto sitzt die Leiste unten links, rechts neben dem linken Widget-Bereich und über der unteren Widget-Reihe. |
| Side distance (px) | Zahl | 10 | Abstand zum linken oder rechten Rand. Bei auto ist es der zusätzliche Abstand zum linken Bereich. |
| Top/bottom distance (px) | Zahl | 10 | Abstand zum oberen oder unteren Rand. Bei auto ist es der zusätzliche Abstand über den unteren Widgets. |
| Max bar length (px) | Zahl, mindestens 60 | 180 | Maximale Länge der längsten Leiste auf dem Bildschirm. Die tatsächliche Länge liegt zwischen etwa 40 % und 100 % davon, weil das Plugin immer eine runde Entfernung wählt. |
| Switch km to m at (m) | Zahl | 999 | Die obere Leiste zeigt Meter, solange sie nicht länger als so viele Meter ist. Bei 999 wechselt sie ab 1 km zu km. |
| Switch nm to yd/ft below (nm) | Dezimalzahl | 0.1 | Die untere Leiste zeigt Yards oder Fuß, wenn sie kürzer als so viele Seemeilen ist. 0,1 sm sind etwa 200 yd. |
| Small nautical unit | yards (yd), feet (ft) | yd | Einheit der unteren Leiste unterhalb des Umschaltwerts. |
| Color | Farbwähler | schwarz | Farbe von Leisten und Text bei Tag. Im Nachtmodus verwendet AvNav Rot. |
| Bar thickness (px) | 1 bis 20 | 3 | Dicke jeder Leiste. |
| Font size (px) | Zahl | 13 | Größe der Entfernungsangaben. |
| Background | transparent, box | transparent | Transparent: kein Hintergrund, mit dünnem hellem Rand um Text und Leisten. Box: ein heller, halbtransparenter Hintergrund. |

Widgets wie RTE oder die Uhr können über der Karte liegen. Mit Position auto findet die Leiste die freie Ecke daneben. Bei den anderen Positionen zählen die Abstände vom Rand der Karte.

**Der Nachtmodus** ist keine Widget-Einstellung. Die Leiste folgt automatisch dem Nachtmodus von AvNav: roter Text und rote Leisten mit dunklem Rand.

### Beispiele für Einheiten je Zoomstufe

| Ungefähr | Obere Leiste | Untere Leiste |
| --- | --- | --- |
| Küstenübersicht | 0 · 25 · 50 km | 0 · 10 · 20 nm |
| Segelrevier | 0 · 2,5 · 5 km | 0 · 1 · 2 nm |
| Hafeneinfahrt | 0 · 250 · 500 m | 0 · 0,1 · 0,2 nm |
| Hafen | 0 · 50 · 100 m | 0 · 50 · 100 yd |
| Steg | 0 · 5 · 10 m | 0 · 5 · 10 yd |

Die App zeigt Dezimalzahlen mit Komma (0,5 nm). Ist eine Leiste so kurz, dass die mittlere Zahl die anderen überlappen würde, lässt das Plugin diese Zahl weg. Der Teilstrich bleibt.

## Einstellungen später ändern

Einstellungen ändern Sie im Bearbeitungsmodus Ihres Layouts, und sie wirken nach dem Speichern.

1. Gehen Sie im Hauptmenü zu **Layouts** und tippen Sie auf **Edit**. Weil Ihr eigenes `user.`-Layout Current ist, kommen Sie direkt in den Bearbeitungsmodus.
2. Tippen Sie auf **On Map** (eventuell über **More**).
3. Tippen Sie in der Liste auf die Zeile **ScaleBar_km_m_nm_yd**.
4. Ändern Sie die Werte und tippen Sie auf **Update**. Danach auf **Ok**.
5. Tippen Sie auf **Finished** und bestätigen Sie mit **Ok**.

Ein Tippen auf die Karte öffnet den Dialog der Maßstabsleiste nicht. Das gilt für alle Karten-Widgets in AvNav: Sie erreichen sie nur über **On Map**. Sie können die Leiste auch nicht mit dem Finger verschieben. Ihren Platz legen Sie mit Position, Side distance und Top/bottom distance fest.

Möchten Sie die Leiste entfernen? Öffnen Sie sie auf dieselbe Weise und tippen Sie auf **Delete**.

Das Ergebnis sehen Sie erst nach dem Speichern. Position auto reicht meistens. Wählen Sie selbst eine Ecke, müssen Sie die Abstände eventuell ein paar Mal anpassen.

## Aktualisieren, deaktivieren und entfernen

Eine neue Version laden Sie über die alte hoch. Ihr Layout und Ihre Einstellungen bleiben erhalten.

### Umstieg von einer Version vom 8. Dezember 2026

Version 1.0.0 hat einen neuen Plugin- und Widget-Namen. AvNav sieht sie deshalb als anderes Plugin, und Sie steigen einmalig um.

1. Entfernen Sie das alte Widget aus Ihrem Layout: Layouts → Edit → On Map → scalebar_ScaleBar → **Delete**.
2. Löschen Sie auf der Seite Plugins das alte Plugin `user-scalebar` mit **Delete**.
3. Laden Sie `avnav-scalebar-double-uom-1.0.0.zip` hoch.
4. Fügen Sie **ScaleBar_km_m_nm_yd** über On Map hinzu und speichern Sie mit Finished → Ok.

Das neue Widget startet mit den Standardwerten, einschließlich Position auto.

### Auf eine neue Version aktualisieren

1. Laden Sie das neue Zip unter [Releases](../../../releases) herunter und legen Sie es auf das Gerät, von dem Sie hochladen (siehe [Installation je Plattform](#installation-je-plattform)). Die Versionsnummer steht im Dateinamen, zum Beispiel `avnav-scalebar-double-uom-1.0.1.zip`.
2. Gehen Sie im Hauptmenü zu **Plugins** und tippen Sie auf **Upload**. Wählen Sie das neue Zip.
3. Fragt AvNav, ob das vorhandene Plugin überschrieben werden darf? Bestätigen Sie. Der Ordner im Zip heißt immer `scalebar-double-uom`, daher erkennt AvNav es als dasselbe Plugin.
4. AvNav lädt den neuen Code automatisch. Manchmal meldet AvNav, dass Sie die App bald neu laden sollten. Starten Sie dann die App neu (Android) oder laden Sie die Seite neu (Browser).

Die Version prüfen Sie, indem Sie auf der Seite Plugins auf `user-scalebar-double-uom` tippen. Die Version steht auch in `plugin.json` im Zip.

Die in Ihrem Layout gespeicherten Werte gelten nach einem Update weiter. Möchten Sie die neuen Standardwerte eines Updates? Entfernen Sie das Widget und fügen Sie es neu hinzu.

### Vorübergehend deaktivieren

1. Tippen Sie auf der Seite Plugins auf `user-scalebar-double-uom`.
2. Tippen Sie auf **Config** und deaktivieren Sie das Plugin.

Das Widget bleibt in Ihrem Layout, wird aber nicht gezeichnet, solange das Plugin deaktiviert ist.

### Entfernen

1. Entfernen Sie zuerst das Widget aus Ihrem Layout: Layouts → Edit → On Map → ScaleBar_km_m_nm_yd → **Delete**. Speichern Sie dann mit Finished → Ok.
2. Tippen Sie auf der Seite Plugins auf `user-scalebar-double-uom` und wählen Sie **Delete**.
3. Möchten Sie den alten Maßstab zurück? Setzen Sie in Display Settings → Map wieder den Haken bei Show ScaleLine.

Im selben Dialog können Sie das Plugin auch wieder als Zip herunterladen, zum Beispiel als Sicherung.

## Fehlerbehebung

Die meisten Probleme liegen bei den Layout-Schritten. Suchen Sie Ihre Situation in der Tabelle.

| Was Sie sehen | Ursache | Lösung |
| --- | --- | --- |
| Es gibt sehr viele System-Layouts. Welches soll ich bearbeiten? | Sie müssen keines auswählen. | Tippen Sie in der Knopfleiste auf **Edit**. Es arbeitet immer mit dem Layout unter **Current**. |
| Dialog „ReadOnly, select a new name“ | Ihr aktuelles Layout ist ein System-Layout. | Geben Sie einen eigenen Namen ohne Punkt ein. AvNav legt eine Kopie `user.<name>` an. |
| Was ist „der rote Rahmen um die Karte“? | So zeigt AvNav, dass Sie im Bearbeitungsmodus sind. | Die ganze Seite wird etwas kleiner, mit einer roten Linie rundherum und anderen Knöpfen. Das ist normal. |
| Ich sehe keinen Knopf On Map | Der Knopf steht im Zusatzmenü. | Tippen Sie in der Knopfleiste auf **More**. Achten Sie darauf, im Bearbeitungsmodus zu sein (Layouts → Edit). |
| On Map ist grau | Es sind keine Karten-Widgets verfügbar: Das Plugin ist nicht geladen. | Prüfen Sie auf der Seite Plugins, ob `user-scalebar-double-uom` aufgeführt und aktiv ist. Sonst starten Sie die App neu. |
| Der Dialog zeigt „Panel“ mit einer Auswahlliste | Sie haben neben die Karte getippt statt auf On Map. | Tippen Sie auf **Cancel** und verwenden Sie **On Map**. Dort ist **Panel: overlay** fest. |
| ScaleBar_km_m_nm_yd steht nicht in der Liste New Widget | Das Plugin ist nicht geladen oder deaktiviert. | Prüfen Sie die Seite Plugins, aktivieren Sie das Plugin über Config und starten Sie die App neu. |
| Ich sehe die Leiste nach dem Hinzufügen nicht | Das Layout ist noch nicht gespeichert. | Tippen Sie auf **Finished** → **Ok**. |
| Zwei Maßstabsleisten | Der eingebaute Maßstab ist noch eingeschaltet. | Display Settings → Map → Haken bei **Show ScaleLine** entfernen. |
| Die Leiste verdeckt RTE, die Uhr oder andere Widgets | Die Widgets liegen über der Karte. | Wählen Sie Position auto, oder erhöhen Sie Side distance oder Top/bottom distance. |
| Tippen auf die Leiste bewirkt nichts | Karten-Widgets lassen sich nicht antippen oder verschieben. | Öffnen Sie die Einstellungen über **On Map** im Bearbeitungsmodus. |
| Die Leiste ist verschwunden | Die AvNav-Einstellung Show User/Plugin objects ist aus. Die Leiste folgt diesem Schalter. | Schalten Sie Show User/Plugin objects in Display Settings → Map wieder ein. Im Split-Modus funktioniert die Leiste in beiden Hälften, weil jede Hälfte ein eigenes AvNav ist. |
| Kein Knopf Upload oder keine Zip-Unterstützung | Ihr AvNav ist älter als 20261102. | Aktualisieren Sie AvNav über den Play Store, oder verwenden Sie `legacy/scalebar-user.js` (siehe unten). |

### Ältere AvNav-Versionen: user.js

Ohne Zip-Plugins können Sie die Maßstabsleiste über die Datei user.js hinzufügen.

1. Gehen Sie zur Dateiseite (Files/Download) und öffnen Sie die Unterseite **User**.
2. Tippen Sie auf `user.js` und wählen Sie **Edit**.
3. Fügen Sie den vollständigen Inhalt von [`legacy/scalebar-user.js`](../legacy/scalebar-user.js) am Ende ein und speichern Sie.
4. Starten Sie AvNav neu. Fügen Sie das Widget **ScaleBar_km_m_nm_yd** über den Knopf MapWidget auf der Kartenseite hinzu.

Verwenden Sie Plugin und user.js nicht gleichzeitig, sonst sehen Sie zwei Leisten.

## Technischer Hintergrund und Versionsgeschichte

Die Maßstabsleiste ist ein AvNav-Karten-Widget. AvNav ruft sie bei jedem Neuzeichnen der Karte auf.

- **Messung:** Das Plugin rechnet zwei Punkte im Abstand von 100 Pixeln in Länge und Breite um und berechnet die Großkreisentfernung dazwischen. Ist die Karte nicht gedreht, misst es auf Höhe der Leiste. Sonst misst es in der Kartenmitte.
- **Runde Werte:** Das Plugin wählt den größten Wert aus der Reihe 1, 2, 5 × 10ⁿ, der in die maximale Leistenlänge passt. Umrechnung: 1 nm = 1852 m, 1 yd = 0,9144 m, 1 ft = 0,3048 m.
- **Darstellung:** Die Leiste ist ein kleines HTML-Element über der Karte und wird nicht in die Karte selbst gezeichnet. Dadurch bleibt sie waagerecht, wenn sich die Karte dreht.
- **Keine Maßstabszahl (1:xxxx):** Eine solche Zahl hängt von der physischen Bildschirmgröße ab, die das Plugin nicht zuverlässig ermitteln kann. Die Leiste selbst stimmt immer.

### Versionen

| Version | Änderungen |
| --- | --- |
| 1.0.0 (9. Dezember 2026) | Neue Namen: Plugin scalebar-double-uom, Widget ScaleBar_km_m_nm_yd. Englische Einstellungen mit Beschreibungen. Position auto neben den Widget-Bereichen. Einstellbarer Wechsel zu m und yd, Farbe und Dicke. Folgt dem AvNav-Schalter Show User/Plugin objects. |
| 20261208.3 | Standardmäßig transparent mit hellem Rand; Einstellung Background; Standard offsetX 150 und offsetY 20. |
| 20261208.2 | Dünne, aneinanderliegende Leisten; Teilstriche bei 0, Mitte und Ende; km oben und nm unten; Yards als Standard. |
| 20261208 | Erste Plugin-Version (Zip). |

### Lizenz und Quellcode

Das Plugin steht unter der MIT-Lizenz, © 2026 teesix. Sie dürfen den Code frei verwenden, ändern und weitergeben, solange der Copyright-Hinweis und der Lizenztext erhalten bleiben. Die Software wird ohne Gewährleistung bereitgestellt. Der vollständige Text steht in [LICENSE](../LICENSE).

Quellcode, Build-Skript und Releases liegen in diesem Repository: [teesix/avnav-scalebar-double-uom-full-zoom](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom). Neue Versionen finden Sie unter [Releases](../../../releases).

### Quellen

- [AvNav-Quellcode und neue Dokumentation (Ordner newDoc)](https://github.com/wellenvogel/avnav)
- [Release 20261102: Zip-Plugins, auch unter Android](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/versions/20261102.md)
- [Plugins: Installation und Aufbau eines Zips](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/plugins.md)
- [User-JavaScript und Karten-Widgets](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/userjs.md)
- [Layouts und der Layout-Editor](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/base/layout.md)
