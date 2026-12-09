# Handleiding schaalbalk-plugin voor AvNav

Versie 1.0.0 · 9 december 2026 · [English](MANUAL.md) · [Deutsch](HANDBUCH.md)

## Inleiding

De schaalbalk-plugin tekent op de kaart van AvNav een schaal die bij elk zoomniveau klopt. Hij werkt op AvNav release 20261102 en nieuwer. Hij is getest op Android en zou ook op Raspberry Pi, Linux en Windows moeten werken (niet getest).

- **Boven: metrisch.** Afstanden in km, en in m zodra de balk korter is dan 1 km.
- **Onder: zeevaart.** Afstanden in nm, en in yards (yd) zodra de balk korter is dan 0,1 nm.
- **Altijd ronde waarden** (1, 2, 5, 10, 20, 50 ...). Decimalen komen alleen voor waar ze nodig zijn, zoals 0,5 nm of 2,5 km.
- **Streepjes** bij 0, halverwege en aan het eind van elke balk. De afstanden staan boven de bovenste balk en onder de onderste balk.
- **Opnieuw gemeten bij elke hertekening.** Bij pannen, zoomen en overzoom meet de plugin de schaal opnieuw, op de hoogte van de balk. Daardoor klopt hij ook op hogere breedtegraden.
- **Blijft horizontaal**, ook als de kaart meedraait (course up).
- **Standaard transparant.** De tekst en de balk hebben een dun licht randje, zodat je ze op elke kaart kunt lezen. In nachtmodus is de tekst rood met een donkere rand.

De ingebouwde schaal van AvNav (Show ScaleLine) blijft altijd in nm staan en toont bij inzoomen waarden als 0,00 nm. Deze plugin is daarvoor de vervanger.

## Benodigdheden en bestanden

Je hebt AvNav 20261102 of nieuwer nodig. Pas vanaf die versie kunnen plugins als zip op Android worden geïnstalleerd. Je versie zie je via hoofdmenu → Version and License.

| Bestand | Waarvoor |
| --- | --- |
| `avnav-scalebar-double-uom-1.0.0.zip` | De plugin. Deze upload je in AvNav. Te downloaden bij [Releases](../../../releases). |
| [`legacy/scalebar-user.js`](../legacy/scalebar-user.js) | Alleen voor oudere AvNav-versies zonder zip-plugins (zie Problemen oplossen). |

In de zip zit één map, `scalebar-double-uom`, met daarin `plugin.mjs` (de code) en `plugin.json` (versie en omschrijving). Je hoeft de zip niet uit te pakken. Zet hem op je telefoon, bijvoorbeeld in Downloads.

De plugin heet in AvNav `user-scalebar-double-uom`. De widget die je op de kaart zet heet `ScaleBar_km_m_nm_yd`.

Plugins op Android mogen alleen JavaScript en CSS bevatten, geen Python. Op Android draait namelijk geen Python-server. Deze plugin gebruikt alleen JavaScript.

## Installatie stap voor stap

De installatie bestaat uit vijf stappen: de plugin uploaden, een eigen layout maken, de widget op de kaart zetten, opslaan en de oude schaal uitzetten. Reken op ongeveer 5 minuten.

### Stap 1: plugin uploaden

1. Open het hoofdmenu en kies **Plugins**.
2. Tik op **Upload** en kies `avnav-scalebar-double-uom-1.0.0.zip`.
3. In de lijst verschijnt `user-scalebar-double-uom`. AvNav laadt de plugin automatisch. Herstart de app voor de zekerheid als de widget straks niet in de lijst staat.

### Stap 2: een eigen layout maken (eenmalig)

AvNav levert alleen system-layouts mee, en die kun je niet bewerken. Bij de eerste keer bewerken maakt AvNav een eigen kopie voor je.

1. Open het hoofdmenu en kies **Layouts**.
2. Bovenaan staat het kopje **Current** met één regel, bijvoorbeeld `system.default`. Dat is de layout die je nu gebruikt. De lange lijst onder **Layouts** kun je negeren.
3. Tik op **Edit** in de knoppenbalk aan de zijkant. Tik niet op een regel in de lijst: **Edit** werkt altijd op de layout onder Current.
4. Er verschijnt een venster "ReadOnly, select a new name". `user.` staat al vooraan. Typ een naam zonder punt, bijvoorbeeld `leno`, en bevestig.
5. AvNav springt naar de kaartpagina. Je zit nu in de bewerkmodus: de pagina is iets kleiner, heeft een rode rand en er staan andere knoppen aan de zijkant.

Heb je al een eigen `user.`-layout als Current? Dan vraagt AvNav niet om een naam en kom je direct in de bewerkmodus.

### Stap 3: de schaalbalk op de kaart zetten

1. Tik in de knoppenbalk op **On Map** ("Map widgets"). Zie je die niet, tik dan eerst op **More**. De knop staat dan in het extra menu.
2. Het venster **Map Widgets** opent. Tik op **Add**.
3. Bovenaan staat **Panel: overlay**. Dat klopt: overlay is de laag over de kaart, en die kun je hier niet wijzigen.
4. Tik bij **New Widget** op het veld en kies **ScaleBar_km_m_nm_yd**.
5. Stel eventueel de instellingen in. Die worden uitgelegd in het volgende hoofdstuk, en de standaardwaarden zijn al goed.
6. Tik op **Insert** en daarna in het venster Map Widgets op **Ok**.

Kun je bij Panel kiezen uit een lijst (left, bottomLeft, top ...)? Dan heb je naast de kaart getikt in plaats van op On Map. Tik dan op **Cancel** en begin opnieuw bij punt 1.

### Stap 4: layout opslaan

1. Tik in de knoppenbalk op **Finished** ("Finish layout").
2. Bevestig met **Ok**. De layout wordt opgeslagen en is meteen actief.

De schaalbalk verschijnt pas na het opslaan.

### Stap 5: ingebouwde schaal uitzetten

1. Open het hoofdmenu en kies **Display Settings**.
2. Open de groep **Map**.
3. Zet het vinkje bij **Show ScaleLine** uit.

De instelling mapScaleBarText in dezelfde groep hoort bij de oude balk. Die kun je laten staan.

## Alle widget-instellingen

De instellingen staan in het venster van de widget (On Map → Add of On Map → ScaleBar_km_m_nm_yd). Elke widget op de kaart heeft zijn eigen waarden, die in je layout worden opgeslagen.

| Instelling (in AvNav) | Waarden | Standaard | Wat het doet |
| --- | --- | --- | --- |
| Bars | km/m + nm/yd, alleen km/m, alleen nm/yd | beide | Welke balken je ziet. Bij beide staat metrisch boven en zeevaart onder. |
| Position | auto, bottom left, bottom right, top left, top right | auto | De hoek van de kaart. Bij auto staat de balk linksonder, rechts van het linker widget-paneel en boven de onderste rij widgets. |
| Side distance (px) | getal | 10 | De afstand tot de linker- of rechterrand. Bij auto is het de extra afstand tot het linker paneel. |
| Top/bottom distance (px) | getal | 10 | De afstand tot de boven- of onderrand. Bij auto is het de extra afstand boven de onderste widgets. |
| Max bar length (px) | getal, minimaal 60 | 180 | De maximale lengte van de langste balk op het scherm. De werkelijke lengte ligt tussen ongeveer 40% en 100% hiervan, omdat de plugin altijd een ronde afstand kiest. |
| Switch km to m at (m) | getal | 999 | De bovenste balk toont meters zolang hij niet langer is dan dit aantal meter. Bij 999 springt hij vanaf 1 km naar km. |
| Switch nm to yd/ft below (nm) | getal met decimalen | 0,1 | De onderste balk toont yards of feet als hij korter is dan dit aantal zeemijl. 0,1 nm is ongeveer 200 yd. |
| Small nautical unit | yards (yd), feet (ft) | yd | De eenheid van de onderste balk onder de omschakelwaarde. |
| Color | kleurkiezer | zwart | De kleur van de balken en de tekst overdag. In nachtmodus gebruikt AvNav rood. |
| Bar thickness (px) | 1 tot 20 | 3 | De dikte van elke balk. |
| Font size (px) | getal | 13 | De tekstgrootte van de afstanden. |
| Background | transparent, box | transparent | Transparent: geen achtergrond, met een dun licht randje om tekst en balk. Box: een lichte, half doorzichtige achtergrond. |

Widgets zoals RTE of de klok kunnen over de kaart liggen. Met position auto zoekt de balk zelf de vrije hoek ernaast. Bij de andere posities tellen de afstanden vanaf de rand van de kaart.

**Nachtmodus** stel je niet in bij de widget. De balk volgt de nachtmodus van AvNav automatisch: rode tekst en balk met een donkere rand.

### Voorbeelden van eenheden per zoomniveau

| Ongeveer | Bovenste balk | Onderste balk |
| --- | --- | --- |
| Overzicht kust | 0 · 25 · 50 km | 0 · 10 · 20 nm |
| Vaargebied | 0 · 2,5 · 5 km | 0 · 1 · 2 nm |
| Haveningang | 0 · 250 · 500 m | 0 · 0,1 · 0,2 nm |
| Haven | 0 · 50 · 100 m | 0 · 50 · 100 yd |
| Steiger | 0 · 5 · 10 m | 0 · 5 · 10 yd |

Is een balk zo kort dat het middelste getal over de andere getallen zou vallen? Dan laat de plugin dat getal weg. Het streepje blijft staan.

## Instellingen later wijzigen

Instellingen wijzig je in de bewerkmodus van je layout, en ze worden actief na het opslaan.

1. Ga in het hoofdmenu naar **Layouts** en tik op **Edit**. Omdat je eigen `user.`-layout Current is, kom je direct in de bewerkmodus.
2. Tik op **On Map** (eventueel via **More**).
3. Tik in de lijst op de regel **ScaleBar_km_m_nm_yd**.
4. Pas de waarden aan en tik op **Update**. Tik daarna op **Ok**.
5. Tik op **Finished** en bevestig met **Ok**.

Op de kaart tikken opent het venster van de schaalbalk niet. Dat geldt voor alle map widgets in AvNav: je bereikt ze alleen via **On Map**. Je kunt de balk ook niet met je vinger verslepen. De plek stel je in met Position, Side distance en Top/bottom distance.

Wil je de balk weghalen? Open hem op dezelfde manier en tik op **Delete**.

Het resultaat zie je pas na het opslaan. Meestal is position auto genoeg. Kies je zelf een hoek, dan moet je de afstanden soms een paar keer aanpassen.

## Bijwerken, uitschakelen en verwijderen

Een nieuwe versie upload je over de oude heen. Je layout en je instellingen blijven daarbij bewaard.

### Overstappen van een versie van 8 december 2026

Versie 1.0.0 heeft een nieuwe plugin- en widgetnaam. AvNav ziet hem daarom als een andere plugin, en je stapt eenmalig over.

1. Haal de oude widget uit je layout: Layouts → Edit → On Map → scalebar_ScaleBar → **Delete**.
2. Verwijder op de Plugins-pagina de oude plugin `user-scalebar` met **Delete**.
3. Upload `avnav-scalebar-double-uom-1.0.0.zip`.
4. Voeg **ScaleBar_km_m_nm_yd** toe via On Map en sla op met Finished → Ok.

De nieuwe widget begint met de standaardwaarden, waaronder Position auto.

### Bijwerken naar een nieuwe versie

1. Download de nieuwe zip bij [Releases](../../../releases) en zet hem op je telefoon. Het versienummer staat in de bestandsnaam, bijvoorbeeld `avnav-scalebar-double-uom-1.0.1.zip`.
2. Ga in het hoofdmenu naar **Plugins** en tik op **Upload**. Kies de nieuwe zip.
3. Vraagt AvNav of de bestaande plugin overschreven mag worden? Bevestig dat. De map in de zip heet altijd `scalebar-double-uom`, zodat AvNav hem als dezelfde plugin herkent.
4. AvNav laadt de nieuwe code automatisch. Soms meldt AvNav dat je de app binnenkort moet herladen. Herstart de app dan.

Controleer de versie door op `user-scalebar-double-uom` te tikken op de Plugins-pagina. De versie staat ook in `plugin.json` in de zip.

De waarden die in je layout staan blijven na een update gelden. Wil je de nieuwe standaardwaarden van een update gebruiken? Verwijder de widget dan en voeg hem opnieuw toe.

### Tijdelijk uitschakelen

1. Tik op de Plugins-pagina op `user-scalebar-double-uom`.
2. Tik op **Config** en schakel de plugin uit.

De widget blijft in je layout staan, maar wordt niet getekend zolang de plugin uit staat.

### Verwijderen

1. Haal eerst de widget uit je layout: Layouts → Edit → On Map → ScaleBar_km_m_nm_yd → **Delete**. Sla daarna op met Finished → Ok.
2. Tik op de Plugins-pagina op `user-scalebar-double-uom` en kies **Delete**.
3. Wil je de oude schaal terug? Zet dan Show ScaleLine weer aan in Display Settings → Map.

In hetzelfde venster kun je de plugin ook weer als zip downloaden, bijvoorbeeld als back-up.

## Andere platforms: Raspberry Pi, Linux en Windows

Volgens de AvNav-documentatie werkt dezelfde zip op alle platforms, omdat hij alleen JavaScript bevat. Een aparte plugin is dus niet nodig. **Let op: de plugin is alleen getest op Android. Op Raspberry Pi, Linux en Windows is hij niet getest.**

| | Android | Raspberry Pi, Linux, Windows |
| --- | --- | --- |
| Zelfde zip | ja | ja |
| Getest | ja | nee |
| Installeren | Plugins → Upload | Plugins → Upload, vanuit de browser op elk apparaat dat met de server verbonden is |
| Waar de plugin komt | AvNav-werkmap, submap plugins | AvNav-datamap, submap plugins (op de Pi: `/home/pi/avnav/data/plugins/scalebar-double-uom`) |
| Layout, widget en instellingen | zoals in deze handleiding | zoals in deze handleiding |

- **Handmatig installeren (Pi en Linux):** je kunt de zip ook zelf uitpakken in de submap `plugins` van de datamap. Daarna staat de map `scalebar-double-uom` met `plugin.mjs` en `plugin.json` erin. Herstart AvNav daarna.
- **Layouts staan op de server.** Op een Pi wordt je layout op de Pi opgeslagen. Alle apparaten die die layout kiezen, krijgen dan dezelfde schaalbalk.
- **Display Settings gelden per apparaat.** Zet Show ScaleLine uit op elk apparaat waarop je de oude schaal niet wilt zien.
- **Debian-pakketten** (system-plugins) zijn niet nodig. Die zijn bedoeld voor plugins met Python-code.

Zie je op een van deze platforms iets geks? Meld het via [Issues](../../../issues).

## Problemen oplossen

De meeste problemen zitten in de layout-stappen. Zoek je situatie op in de tabel.

| Wat je ziet | Oorzaak | Oplossing |
| --- | --- | --- |
| Er zijn heel veel system-layouts. Welke moet ik bewerken? | Je hoeft er geen te kiezen. | Tik op **Edit** in de knoppenbalk. Dat werkt altijd op de layout onder **Current**. |
| Venster "ReadOnly, select a new name" | Je huidige layout is een system-layout. | Typ een eigen naam zonder punt. AvNav maakt een kopie `user.<naam>`. |
| Wat is "de rode rand om de kaart"? | Zo laat AvNav zien dat je in de bewerkmodus zit. | De hele pagina wordt iets kleiner, met een rode lijn eromheen en andere knoppen. Dat is normaal. |
| Ik zie geen knop On Map | De knop staat in het extra menu. | Tik op **More** in de knoppenbalk. Zorg dat je in de bewerkmodus zit (Layouts → Edit). |
| On Map is grijs | Er zijn geen map widgets beschikbaar: de plugin is niet geladen. | Kijk op de Plugins-pagina of `user-scalebar-double-uom` erbij staat en actief is. Herstart anders de app. |
| Venster toont "Panel" met een keuzelijst | Je hebt naast de kaart getikt in plaats van op On Map. | Tik op **Cancel** en gebruik **On Map**. Daar staat **Panel: overlay** vast. |
| ScaleBar_km_m_nm_yd staat niet in de lijst bij New Widget | De plugin is niet geladen of staat uit. | Controleer de Plugins-pagina, schakel de plugin in via Config en herstart de app. |
| Ik zie de balk niet na het toevoegen | De layout is nog niet opgeslagen. | Tik op **Finished** → **Ok**. |
| Twee schaalbalken | De ingebouwde schaal staat nog aan. | Display Settings → Map → vinkje **Show ScaleLine** uit. |
| De balk ligt over RTE, de klok of andere widgets | De widgets liggen over de kaart heen. | Kies Position auto, of verhoog Side distance of Top/bottom distance. |
| Tikken op de balk doet niets | Map widgets zijn niet aan te tikken of te verslepen. | Open de instellingen via **On Map** in de bewerkmodus. |
| De balk is verdwenen | De AvNav-instelling Show User/Plugin objects staat uit. De balk volgt die schakelaar. | Zet Show User/Plugin objects weer aan in Display Settings → Map. In split-modus werkt de balk in beide helften, want elke helft is een eigen AvNav. |
| Geen knop Upload of geen zip-ondersteuning | Je AvNav is ouder dan 20261102. | Werk AvNav bij via de Play Store, of gebruik `legacy/scalebar-user.js` (zie hieronder). |

### Oudere AvNav-versies: user.js

Zonder zip-plugins kun je de schaalbalk via het bestand user.js toevoegen.

1. Ga naar de pagina met bestanden (Files/Download) en open de subpagina **User**.
2. Tik op `user.js` en kies **Edit**.
3. Plak de volledige inhoud van [`legacy/scalebar-user.js`](../legacy/scalebar-user.js) onderaan en sla op.
4. Herstart AvNav. Voeg de widget **ScaleBar_km_m_nm_yd** toe via de MapWidget-knop op de kaartpagina.

Gebruik niet de plugin en user.js tegelijk, anders zie je twee balken.

## Technische achtergrond en versiegeschiedenis

De schaalbalk is een AvNav map widget. AvNav roept hem aan bij elke hertekening van de kaart.

- **Meting:** de plugin rekent twee punten op 100 pixels afstand van elkaar om naar lengte- en breedtegraad, en berekent daartussen de grootcirkelafstand. Is de kaart niet gedraaid, dan meet hij op de hoogte van de balk. Anders meet hij in het kaartmidden.
- **Ronde waarden:** de plugin kiest de grootste waarde uit de reeks 1, 2, 5 × 10ⁿ die binnen de maximale balklengte past. Omrekening: 1 nm = 1852 m, 1 yd = 0,9144 m, 1 ft = 0,3048 m.
- **Weergave:** de balk is een klein HTML-element over de kaart, niet getekend in de kaart zelf. Daardoor blijft hij horizontaal als de kaart draait.
- **Geen schaalgetal (1:xxxx):** zo'n getal hangt af van de fysieke schermgrootte, en die kan de plugin niet betrouwbaar bepalen. De balk zelf klopt wel altijd.

### Versies

| Versie | Wijzigingen |
| --- | --- |
| 1.0.0 (9 december 2026) | Nieuwe namen: plugin scalebar-double-uom, widget ScaleBar_km_m_nm_yd. Engelse instellingen met uitleg. Positie auto naast de widget-panelen. Instelbare omschakeling naar m en yd, kleur en dikte. Volgt de AvNav-schakelaar Show User/Plugin objects. |
| 20261208.3 | Standaard transparant met een licht randje; instelling background; standaard offsetX 150 en offsetY 20. |
| 20261208.2 | Dunne balken tegen elkaar; streepjes bij 0, halverwege en aan het eind; km boven en nm onder; yards als standaard. |
| 20261208 | Eerste plugin-versie (zip). |

### Licentie en broncode

De plugin valt onder de MIT-licentie, © 2026 teesix. Je mag de code vrij gebruiken, aanpassen en verspreiden, zolang de copyrightvermelding en de licentietekst erbij blijven. De software wordt geleverd zonder garantie. De volledige tekst staat in [LICENSE](../LICENSE).

De broncode, het bouwscript en de releases staan in deze repository: [teesix/avnav-scalebar-double-uom-full-zoom](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom). Nieuwe versies vind je onder [Releases](../../../releases).

### Bronnen

- [AvNav-broncode en nieuwe documentatie (map newDoc)](https://github.com/wellenvogel/avnav)
- [Release 20261102: zip-plugins, ook op Android](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/versions/20261102.md)
- [Plugins: installatie en opbouw van een zip](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/plugins.md)
- [User JavaScript en map widgets](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/userjs.md)
- [Layouts en de layout-editor](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/base/layout.md)
