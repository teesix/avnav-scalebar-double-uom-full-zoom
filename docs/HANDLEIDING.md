# Handleiding schaalbalk-plugin voor AvNav

Plugin versie 1.1.0 · handleiding v0.15 · 13 december 2026

Deze handleiding is er ook in het Engels (English) en het Duits (Deutsch). Alle taalversies staan in de [map docs](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/tree/main/docs).

## Inleiding

De schaalbalk-plugin tekent op de kaart van AvNav een schaal die bij elk zoomniveau klopt. Hij werkt op AvNav release 20261102 en nieuwer. Hij is getest op Android en zou ook op Raspberry Pi, Linux en Windows moeten werken (niet getest). De installatie is op alle platforms hetzelfde, zie **Installeren per platform**.

- **Boven: metrisch.** Afstanden in km, en in m zodra de balk korter is dan 1 km.
- **Onder: zeevaart.** Afstanden in nm, en in yards (yd) zodra de balk korter is dan 0,1 nm.
- **Altijd ronde waarden** (1, 2, 5, 10, 20, 50...). Decimalen komen alleen voor waar ze nodig zijn, zoals 0,5 nm of 2,5 km.
- **Streepjes** bij 0, halverwege en aan het eind van elke balk. De afstanden staan boven de bovenste balk en onder de onderste balk.
- **Opnieuw gemeten bij elke hertekening.** Bij pannen, zoomen en overzoom meet de plugin de schaal opnieuw, op de hoogte van de balk. Daardoor klopt hij ook op hogere breedtegraden.
- **Blijft horizontaal**, ook als de kaart meedraait (course up).
- **Standaard transparant.** De tekst en de balk hebben een dun licht randje, zodat je ze op elke kaart kunt lezen. In nachtmodus is de tekst rood met een donkere rand.

De ingebouwde schaal van AvNav (Show ScaleLine) blijft altijd in nm staan en toont bij sterk inzoomen waarden als 0,00 nm. Deze plugin is daarvoor de vervanger.

## Benodigdheden en bestanden

Je hebt AvNav 20261102 of nieuwer nodig. Pas vanaf die versie kunnen plugins als zip op Android worden geïnstalleerd. Je versie zie je via **Menu** → Version and License.

| Bestand | Waarvoor |
| --- | --- |
| `avnav-scalebar-double-uom-1.0.0.zip` | De plugin. Deze upload je in AvNav. Te downloaden op de [Releases-pagina](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/releases), onder het kopje **Assets**. |
| [`legacy/scalebar-user.js`](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/blob/main/legacy/scalebar-user.js) | Alleen voor oudere AvNav-versies zonder zip-plugins (zie Problemen oplossen). |

In de zip zit één map, `scalebar-double-uom`, met daarin `plugin.mjs` (de code) en `plugin.json` (versie en omschrijving). Pak de zip niet uit! Let op dat je bestandsbeheer-app dat ook niet doet (zie **stap 1**). Zet hem op het apparaat waarmee je uploadt: bij de Android-app de telefoon of tablet zelf, bij een Pi, Linux of Windows het apparaat waarop je de browser gebruikt. Zie **Installeren per platform**.

De plugin heet in AvNav `user-scalebar-double-uom`. De widget die je op de kaart zet heet `ScaleBar_km_m_nm_yd`.

Plugins op Android mogen alleen JavaScript en CSS bevatten, geen Python. Op Android draait namelijk geen Python-server. Deze plugin gebruikt alleen JavaScript.

## Snelle installatie

Voor wie AvNav al kent. Alle stappen staan erin, zonder uitleg. Wil je weten wat je doet en waarom, gebruik dan de **uitgebreide installatie**.

1. Download `avnav-scalebar-double-uom-1.0.0.zip` (of de nieuwere versie) van de [Releases-pagina](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/releases) (onder **Assets**) op het apparaat waarmee je AvNav bedient. Pak de zip niet uit! Let op dat je bestandsbeheer-app dat ook niet doet.
2. **Menu** → **Plugins** → **Upload** → kies de zip.
3. **Menu** → **Layouts** → **Edit** (de knop in de knoppenbalk).
   - Is Current een `system.`-layout? Typ een eigen naam zonder punt, bijvoorbeeld `mijn_layout`, en tik op **Ok**. AvNav maakt de kopie `user.mijn_layout`.
   - Is Current al een `user.`-layout? Dan vraagt AvNav niets en wordt de schaalbalk direct aan die layout toegevoegd. Wil je een andere layout gebruiken, tik die dan eerst in de lijst aan en activeer hem.
4. Je staat nu op het navigatiescherm in de bewerkmodus (rode rand). Tik op **On Map** → **Add**.
5. Kies bij **New Widget**: **ScaleBar_km_m_nm_yd** → **Insert** → **Ok**.
6. Tik op **Finished** → **Ok**. De schaalbalk verschijnt.
7. **Menu** → **Display Settings** → **Map** → vinkje **Show ScaleLine** uit → **Ok**.
8. Tik op het rode icoontje rechtsboven en daarna op **Ok** om de gewijzigde instellingen op de server vast te leggen. Je ziet "settings saved".

## Uitgebreide installatie met uitleg

Deze uitleg is voor wie nog niet eerder een plugin in AvNav heeft geïnstalleerd. Bij elke stap staat wat je ziet en waarom je het doet. De plaatjes zijn gemaakt op een Android-tablet; op een telefoon of in een browser zien de schermen er hetzelfde uit, alleen anders verdeeld. Reken op 10 minuten.

Kom je er niet uit? Geen probleem. Vraag een AI-assistent om je te helpen; Gemini en de gratis versies van ChatGPT en Claude kunnen dat prima. Je kunt ook een vraag stellen bij **Discussions**.

### Even vooraf: vier begrippen

- **Navigatiescherm.** Het hoofdscherm met de kaart, waarmee AvNav start. In het menu van AvNav heet het **Navigation**, in de Engelse AvNav-documentatie "Navigation page".
- **Menu.** De knop **Menu** bovenaan rechts op het navigatiescherm, in de knoppenbalk, opent een uitschuifmenu met onder meer **Display Settings**, **Layouts** en **Plugins**.
- **Knoppenbalk.** De kolom met knoppen aan de rechterkant van het scherm. Welke knoppen erin staan, verschilt per pagina.
- **Widget.** Een venstertje met gegevens of een tekening, zoals de snelheid, de klok of deze schaalbalk. Welke widgets je ziet en waar ze staan, bepaalt de layout.

### Stap 1: de zip op je apparaat zetten

AvNav installeert een plugin uit één zip-bestand. Dat bestand moet op het apparaat staan waarmee je AvNav bedient.

1. Open op dat apparaat de Releases-pagina van deze plugin:
   https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/releases
2. Kijk bij de bovenste versie op de pagina (dat is de nieuwste, ook als er "Pre-release" bij staat) onder het kopje **Assets** en tik op `avnav-scalebar-double-uom-1.0.0.zip` (of de nieuwere versie).

   ![Releases-pagina met de zip onder Assets](plaatjes/S00a-releases-assets.png)

3. De browser vraagt waar het bestand moet komen. Laat **Downloads** staan en tik op **Downloaden**.

   ![Downloaden naar Downloads](plaatjes/S00b-downloaden.png)

4. Pak de zip niet uit! AvNav wil de zip zelf. Let op dat je bestandsbeheer-app dat ook niet doet.

**Download de zip het liefst direct van GitHub op het apparaat zelf**, zoals hierboven. Dat werkt op Android zonder problemen: de zip komt ongewijzigd in Downloads.

**Let op bij andere routes.** Stuur je de zip bijvoorbeeld per mail naar je tablet, dan kan het gebeuren dat Android of de mail-app hem bij het openen van de bijlage meteen uitpakt. Ook Files van Google pakt de zip uit als je hem aantikt en **Extract** (Uitpakken) kiest; staat daarbij het vinkje **Delete ZIP file** aan, dan is de zip daarna weg. Je houdt dan alleen een map over, en die kan AvNav niet gebruiken.

- Tik de zip in de bestandsbeheer-app dus niet aan. Bij het uploaden in stap 2 kies je hem rechtstreeks vanuit AvNav.
- Is de zip toch uitgepakt of verdwenen? Download hem dan opnieuw van de Releases-pagina.
- Blijft je bestandsbeheer-app de zip uitpakken? Installeer dan een andere, bijvoorbeeld *Material Files* (gratis, zonder reclame, in de Play Store). Die pakt niets uit zonder dat je erom vraagt.

Gebruik je AvNav op een Raspberry Pi, Linux of Windows via een browser? Dan download je de zip op het apparaat waarop die browser draait, niet op de Pi zelf. Zie **Installeren per platform**.

### Stap 2: de plugin uploaden

1. Tik op het navigatiescherm rechtsboven op **Menu**.

   ![Navigatiescherm met de knop Menu rechtsboven](plaatjes/S01a-kaart-menu-knop.jpg)

2. Het menu schuift open. Tik op **Plugins**.

   ![Menu met Plugins onderaan](plaatjes/S01b-menu-plugins.jpg)

3. Je ziet de lijst met plugins die al geïnstalleerd zijn. Tik in de knoppenbalk op **Upload**.

   ![Plugins-pagina met de knop Upload](plaatjes/S02-plugins-upload.png)

4. Het venster om een bestand te kiezen opent. Ga naar **Downloads** en tik op `avnav-scalebar-double-uom-1.0.0.zip` (of de nieuwere versie).

   ![Bestand kiezen in Downloads](plaatjes/S03-bestand-kiezen.png)

5. Na een paar seconden staat `user-scalebar-double-uom` in de lijst, met een groen bolletje en **running**. Het voorvoegsel `user-` geeft aan dat jij de plugin hebt toegevoegd, en dat deze geen standaard onderdeel is van AvNav.

   ![Plugins-pagina met user-scalebar-double-uom running](plaatjes/S04-plugin-running.png)

AvNav laadt de plugin direct na het uploaden; herladen is niet nodig. Alleen als de schaalbalk straks niet in de lijst met widgets staat (stap 6), herstart je de app (Android) of vernieuw je de pagina (browser).

De plugin is nu geïnstalleerd, maar je ziet nog niets op de kaart. De schaalbalk is een widget, en een widget komt pas op de kaart als je hem aan je layout toevoegt. Dat doe je in de volgende stappen.

### Stap 3: wat is een layout?

Een **layout** is de indeling van je schermen, bijvoorbeeld welke widgets je ziet, en waar. Denk aan het paneel links met positie en koers, de balk onderin met snelheid en tijd, en de dingen die over de kaart heen liggen, zoals straks de schaalbalk. Een layout geldt voor het navigatiescherm en voor de dashboardpagina's.

Je kunt meerdere layouts hebben en ook nieuwe aanmaken, maar per apparaat gebruik je er steeds één. Die heet de **Current** layout. Een telefoon en een tablet kunnen elk een andere layout gebruiken.

Aan het begin van de naam zie je wat voor layout het is:

| Begint met | Wat het is | Kun je hem bewerken? |
| --- | --- | --- |
| `system.` | Meegeleverd met AvNav, bijvoorbeeld `system.default`. | Nee. AvNav maakt bij bewerken een kopie. |
| `plugin.` | Meegeleverd met een plugin. | Nee. |
| `user.` | Je eigen layout, bijvoorbeeld `user.mijn_eigen_layout` of `user.test_layout_1`. | Ja. |

Waar wordt een layout bewaard? Dat zit in twee delen:

- **De layout zelf** (welke widgets waar staan) wordt bewaard op de AvNav-server: bij een Raspberry Pi, Linux of Windows op die computer, bij de Android-app in de app zelf.
- **Welke layout een apparaat gebruikt** wordt op het apparaat zelf bewaard: in de browser, of in de AvNav-app op Android. Een telefoon en een tablet aan dezelfde Pi kunnen dus elk een andere layout kiezen. Ook twee verschillende browsers op dezelfde computer onthouden dit elk apart.

Kiezen twee apparaten dezelfde layout, dan krijgen ze dezelfde indeling. Pas je de layout op het ene apparaat aan, dan ziet het andere apparaat de wijziging pas als je daar AvNav herlaadt of de layout opnieuw kiest.

Belangrijk om te onthouden: **AvNav bewerkt altijd de Current layout.**

- Heb je nog nooit een eigen layout gemaakt, dan staat onder Current een `system.`-layout. Je hoeft dan niets in de lijst te kiezen: bij **Edit** maakt AvNav een eigen kopie voor je.
- Heb je al eigen `user.`-layouts, bijvoorbeeld voor verschillende doeleinden? Kies dan eerst in de lijst de layout waaraan je de schaalbalk wilt toevoegen, zodat die Current wordt.
- Beide mogelijkheden worden hieronder in detail uiteengezet.

### Stap 4: de Layouts-pagina openen

1. Tik op **Menu** en kies **Layouts**.

   ![Menu met Layouts](plaatjes/S05a-menu-layouts.png)

2. Je ziet twee delen:
   - Bovenaan, onder **Current**, één regel: de layout die dit apparaat nu gebruikt. Bij een nieuwe installatie is dat meestal `system.default`.
   - Daaronder, onder **Layouts**, een lijst met alle andere layouts. Die heb je alleen nodig als je al eigen layouts hebt (die beginnen met `user.`) en er een van wilt gebruiken om de plugin aan toe te voegen.

   ![Layouts-pagina met Current en de knop Edit](plaatjes/S05b-layouts-pagina.png)

3. Tik je op een layout in de lijst, dan opent een venster waarin je hem kunt activeren. Pas na **Activate** wordt hij Current. Hoe dat gaat, zie je bij geval B in stap 5.

### Stap 5: de layout bewerken

Tik in de knoppenbalk op **Edit**. Wat er nu gebeurt, hangt af van de layout onder Current.

**Geval A: Current is een `system.`-layout (bijvoorbeeld `system.default`).**
Die behoor je niet te veranderen. AvNav maakt daarom een kopie die van jou is.

1. Er verschijnt een venster "ReadOnly, select a new name". Vóór het veld staat al `user.`. Typ een naam zonder punt, bijvoorbeeld `mijn_layout`, `Pieter` of `test_schaalbalk`.

   ![Venster ReadOnly, select a new name](plaatjes/S06-readonly-nieuwe-naam.png)

2. Tik op **Ok**. Het scherm springt naar het navigatiescherm in bewerkmodus. AvNav heeft de layout `user.mijn_layout` aangemaakt, of welke naam je ook maar hebt opgegeven. Die is een exacte kopie van de system-layout en wordt meteen de Current layout.


**Geval B: Current is al een `user.`-layout (bijvoorbeeld `user.mijn_layout`).**
AvNav vraagt dan niets en de schaalbalk wordt direct aan die layout toegevoegd. Let op:

- Wat je toevoegt, komt in deze layout. Gebruiken andere apparaten dezelfde layout (bijvoorbeeld een tweede tablet aan dezelfde Pi), dan zien die de schaalbalk ook, zodra ze AvNav herladen.
- Wil je je bestaande layout liever onaangeroerd laten en een nieuwe opbouwen, gebaseerd op een system-layout? Kies dan eerst in de lijst een `system.`-layout, activeer hem zodat hij Current wordt, en tik op **Edit**. Je komt dan in geval A en maakt dus een nieuwe eigen layout met een eigen naam, gebaseerd op de system-layout die je Current hebt gemaakt.
- Wil je wel een bestaande `user.`-layout gebruiken om de schaalbalk aan toe te voegen, zorg dan dat die onder Current staat. Staat hij daar nog niet maar in de lijst eronder, dan gaat dat zo:

  1. Zoek de layout in de lijst. In het voorbeeld staat `user.mijn_andere_layout` onder Current, en we willen `user.mijn_bestaande_layout` gebruiken.

     ![Layouts-pagina met een user-layout onder Current](plaatjes/S05c-user-layout-in-lijst.png)

  2. Tik op de layout. Er opent een venster met onder meer **Delete**, **Rename**, **Copy**, **Download** en **Activate**. Tik op **Activate**. (Met **Cancel** sluit je het venster zonder iets te veranderen.)

     ![Venster van een layout met de knop Activate](plaatjes/S05d-layout-popup-activate.png)

  3. De layout staat nu onder Current. Tik daarna op **Edit**.

     ![De gekozen layout staat onder Current](plaatjes/S05e-user-layout-current.png)

  4. Het scherm springt naar het navigatiescherm in bewerkmodus.

**Hoe zie je dat je in de bewerkmodus van het navigatiescherm zit?**
De pagina is iets kleiner, er staat een rode rand omheen en de knoppenbalk heeft andere knoppen, zoals **Finished**, **Undo**, **Config** en **On Map**. Zolang die rode rand er staat, ben je de layout aan het bewerken.

### Stap 6: de schaalbalk op de kaart zetten

Widgets kunnen op twee soorten plekken staan: in de panelen rond de kaart, of over de kaart heen. De schaalbalk ligt over de kaart. Die widgets heten **map widgets** en je voegt ze toe via **On Map**.

1. Tik in de knoppenbalk op **On Map** (onderaan; niet zichtbaar? Dan staat die op een klein scherm achter **More**) **(1)**. Het venster **Map Widgets** opent. Het toont de map widgets die al in je layout staan; de lijst kan leeg zijn. Tik op **Add** **(2)**.

   ![Bewerkmodus met rode rand en het venster Map Widgets](plaatjes/S07-bewerkmodus-map-widgets.jpg)

2. Het venster **Select Widget** opent. Bij **Panel** staat **overlay**: over de kaart heen. Dat ligt vast en dat klopt. Tik op **-Select Widget-** naast **New Widget**.

   ![Select Widget met Panel overlay](plaatjes/S08-select-widget-overlay.jpg)

3. Kies **ScaleBar_km_m_nm_yd** uit de lijst.

   ![Lijst New Widget met ScaleBar_km_m_nm_yd](plaatjes/S09a-new-widget-lijst.jpg)

4. Nu staan de instellingen van de schaalbalk in het venster. De standaardwaarden zijn voorlopig goed. Mocht je iets willen aanpassen, bijvoorbeeld de grootte of positie: wat de instellingen doen staat in het hoofdstuk **Alle widget-instellingen**. Tik op **Insert**.

   ![Instellingen van de schaalbalk met de knop Insert](plaatjes/S09b-widget-instellingen-insert.jpg)

5. Je bent terug in het venster **Map Widgets**, met `ScaleBar_km_m_nm_yd` in de lijst. Tik op **Ok**.

   ![Map Widgets met de schaalbalk in de lijst](plaatjes/S09c-map-widgets-ok.jpg)


### Stap 7: de layout opslaan

De schaalbalk staat al linksonder op de kaart, maar de layout is nog niet bewaard.

1. Tik in de knoppenbalk op **Finished** (bovenaan, met rode rand).

   ![Bewerkmodus met de schaalbalk en de knop Finished](plaatjes/S10a-finished.jpg)

2. Het venster **Save Layout Changes?** toont de naam van je layout. Tik op **Ok**. (Met **Discard changes** gooi je alles weg wat je in deze bewerkmodus hebt gedaan.)

   ![Venster Save Layout Changes](plaatjes/S10b-save-layout-changes.jpg)

3. De rode rand verdwijnt. Linksonder staat de nieuwe schaalbalk (km/m boven, nm onder). In het midden onderaan staat nog de oude schaal van AvNav; die zet je in stap 8 uit.

   ![Kaart met de nieuwe en de oude schaal](plaatjes/S10c-resultaat-twee-schalen.jpg)

### Stap 8: de oude schaal van AvNav uitzetten

AvNav heeft zelf ook een schaalbalk. Die staat altijd in zeemijlen en toont bij sterk inzoomen waarden als 0,00 nm. Zet hem uit, anders zie je twee schalen.

1. Tik op **Menu** en kies **Display Settings**.

   ![Menu met Display Settings](plaatjes/S11a-menu-display-settings.jpg)

2. Links staan de **Settings Groups**. Tik op **Map**.

   ![Display Settings met de groepen](plaatjes/S11b-settings-groepen.png)

3. Het venster **Map** opent. Bij **Show ScaleLine** staat een vinkje.

   ![Map-instellingen met Show ScaleLine aan](plaatjes/S11c-map-scaleline-aan.png)

4. Haal het vinkje bij **Show ScaleLine** weg **(1)** en tik op **Ok** **(2)**.

   ![Map-instellingen met Show ScaleLine uit](plaatjes/S11d-map-scaleline-uit.png)

Display Settings worden op het apparaat zelf bewaard: in de browser, of in de AvNav-app op Android. In stap 9 leg je ze ook op de server vast; op een ander apparaat kun je ze dan laden via **Display Settings** → **Load**. Anders herhaal je deze stap op elk apparaat.

### Stap 9: de instellingen op de server vastleggen

1. Terug op de kaart staat alleen nog de nieuwe schaalbalk. Rechtsboven zie je een rood icoontje. Dat betekent dat er wijzigingen in de settings zijn die nog niet op de server zijn vastgelegd. Tik erop.

   ![Kaart met alleen de nieuwe schaalbalk en het rode icoontje](plaatjes/S12a-rood-icoon.jpg)

2. Het venster "Settings are changed, select name to save to server" toont een naam die begint met `user.settings-`. Tik op **Ok** om de wijzigingen in deze user.settings vast te leggen.

   ![Venster om de settings op de server op te slaan](plaatjes/S12b-settings-opslaan-server.jpg)

3. Je ziet "settings saved". Het rode icoontje is weg.

   ![Melding settings saved](plaatjes/S12c-settings-saved.jpg)

Klaar. Wil je later iets aan de schaalbalk veranderen, zie **Instellingen later wijzigen**.

## Installeren per platform

**De installatie is op elk platform hetzelfde:** **Menu** → **Plugins** → **Upload** → kies de zip. Er is één zip voor alle platforms, want de plugin bevat alleen JavaScript (geen Python). Ook de stappen daarna (eigen layout, widget op de kaart, opslaan, oude schaal uit) zijn overal gelijk. Het enige verschil is vanaf welk apparaat je uploadt.

| Platform | Waar je uploadt | Herladen als de widget ontbreekt | Map waarin AvNav de plugin zet | Getest |
| --- | --- | --- | --- | --- |
| Android (AvNav-app) | In de app zelf. Zet de zip eerst op de telefoon of tablet, bijvoorbeeld in Downloads. | App afsluiten en opnieuw starten | Werkmap van de app, submap `plugins`. Bij Internal Storage (standaard) kun je daar niet bij met een bestandsbeheerder. Bij External Storage: `Android/data/de.wellenvogel.avnav.main/files/plugins` | ja |
| Raspberry Pi met AvNav-image | In een browser op een apparaat dat met de Pi verbonden is, bijvoorbeeld `http://<ip-van-de-pi>:8080`, of in Firefox op het scherm van de Pi. De zip moet op het apparaat staan waarop die browser draait. | Pagina vernieuwen | `/home/pi/avnav/data/plugins` | nee |
| Raspberry Pi met OpenPlotter | Idem: browser naar de Pi, standaard poort 8080 | Pagina vernieuwen | Datamap van AvNav (de map met `avnav_server.xml`), submap `plugins` | nee |
| Linux (pakket, `avnavservice`) | Browser op dezelfde computer (`http://localhost:8080`) of op een ander apparaat in het netwerk | Pagina vernieuwen | `~/avnav/plugins` | nee |
| Windows (`avnavservice`) | Browser; het AvNav-icoon in het systeemvak → **Open** opent hem | Pagina vernieuwen | `C:\Users\<naam>\AvNav\plugins` (de map AvNav in je gebruikersprofiel) | nee |

**En "AvNav in de browser"?** Dat is geen apart platform. Een browser toont altijd de AvNav van een server: een Raspberry Pi, een Linux- of Windows-computer. Je installeert de plugin één keer op die server, en daarna krijgt elke browser die met de server verbonden is hem automatisch: telefoon, tablet, laptop of het scherm aan boord. Je hoeft niets per apparaat te installeren.

- **Layouts staan op de server.** Bij een Pi, Linux of Windows wordt je layout op die computer bewaard. Elk apparaat dat die layout kiest, krijgt dezelfde schaalbalk. Op Android staat de layout in de app.
- **Display Settings worden per apparaat bewaard.** Zet Show ScaleLine uit op elk apparaat of in elke browser waar je de oude schaal niet wilt zien, of laad daar de op de server opgeslagen settings via **Display Settings** → **Load**.
- **Handmatig installeren** (Pi, Linux, Windows, of Android met External Storage) kan ook: pak de zip uit in de map `plugins` hierboven, zodat er `plugins/scalebar-double-uom/plugin.mjs` staat, en herstart AvNav. Uploaden via Plugins → Upload is eenvoudiger en doet hetzelfde.
- **Debian-pakketten** (system-plugins) zijn niet nodig. Die zijn bedoeld voor plugins met Python-code.

Bron: de AvNav-documentatie over [plugins](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/plugins.md), [Android](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/android.md), [Raspberry Pi](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/raspberry.md), [Linux](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/linux.md) en [Windows](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/windows.md). Zie je op een platform iets geks? Meld het, zie **Vragen en meldingen**.

## Alle widget-instellingen

De instellingen staan in het venster van de widget. Bij de installatie kom je daar in stap 6: **On Map** → **Add** → bij **New Widget** kies je **ScaleBar_km_m_nm_yd**. Later kom je er via **Menu** → **Layouts** → **Edit** → **On Map** → tik in de lijst op **ScaleBar_km_m_nm_yd**; zie hieronder bij **Instellingen later wijzigen**. Elke widget op de kaart heeft zijn eigen waarden, die in je layout worden opgeslagen. Ze staan niet bij User Apps in het menu: deze plugin heeft daar geen eigen pagina.

| Instelling (in AvNav) | Waarden | Standaard | Wat het doet |
| --- | --- | --- | --- |
| Bars | km/m + nm/yd, alleen km/m, alleen nm/yd | beide | Welke balken je ziet. Bij beide staat metrisch boven en zeevaart onder. |
| Position | auto, bottom left, bottom right, top left, top right | auto | De hoek van de kaart. Bij auto staat de balk linksonder, rechts van het linker widget-paneel en boven de onderste rij widgets. |
| Side distance (px) | getal | 10 | De afstand tot de linker- of rechterrand. Bij auto is het de extra afstand tot het linker paneel. |
| Top/bottom distance (px) | getal | 10 | De afstand tot de boven- of onderrand. Bij auto is het de extra afstand boven de onderste widgets. |
| Max bar length (px) | getal, minimaal 60 | 180 | De maximale lengte van de langste balk op het scherm in pixels. De werkelijke lengte ligt tussen ongeveer 40% en 100% hiervan, omdat de plugin altijd een ronde schaalafstand kiest. |
| Switch km to m at (m) | getal | 999 | De bovenste balk toont meters zolang hij niet langer is dan dit aantal meter. Bij 999 springt hij vanaf 1 km naar km. |
| Switch nm to yd/ft below (nm) | getal met decimalen | 0,1 | De onderste balk toont yards of feet als hij korter is dan dit aantal zeemijl. 0,1 nm is ongeveer 200 yd; dat is ook één kabellengte (cable). |
| Small nautical unit | yards (yd), feet (ft) | yd | De eenheid van de onderste balk onder de omschakelwaarde. |
| Color | kleurkiezer | zwart | De kleur van de balken en de tekst overdag. In nachtmodus gebruikt AvNav rood. |
| Bar thickness (px) | 1 tot 20 | 3 | De dikte van elke balk. |
| Font size (px) | getal | 13 | De tekstgrootte van de afstanden. |
| Over hidden buttons | on, off | on | Alleen voor de posities rechts. On: als AvNav de knoppen verbergt (Display Settings → auto hide buttons on NavPage), schuift de balk naar rechts, over de plek van de knoppen. Je kunt daar nog steeds tikken om de knoppen terug te halen, want tikken gaat door de balk heen. Off: de balk blijft links van de knoppenbalk. Met "float map behind buttons" blijven zichtbare knoppen altijd vrij. |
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

1. Tik op **Menu**, kies **Layouts** en tik op **Edit**. Omdat je eigen `user.`-layout Current is, kom je direct in de bewerkmodus.
2. Tik op **On Map** (niet zichtbaar? Dan staat die op een klein scherm achter **More**).
3. Tik in de lijst op de regel **ScaleBar_km_m_nm_yd**.
4. Pas de waarden aan en tik op **Update**. Tik daarna op **Ok**.
5. Tik op **Finished** en bevestig met **Ok**.

Op de kaart tikken opent het venster van de schaalbalk niet. Dat geldt voor alle map widgets in AvNav: je bereikt ze alleen via **On Map**. Je kunt de balk ook niet met je vinger verslepen. De plek stel je in met Position, Side distance en Top/bottom distance.

Wil je de balk weghalen? Open hem op dezelfde manier en tik op **Delete**.

Het resultaat zie je pas na het opslaan. Meestal is position auto genoeg. Kies je zelf een hoek, dan moet je de afstanden soms een paar keer aanpassen.

## Bijwerken, uitschakelen en verwijderen

Een nieuwe versie upload je over de oude heen. Je layout en je instellingen blijven daarbij bewaard.

### Bijwerken naar een nieuwe versie

1. Download de nieuwe zip bij [Releases](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/releases) en zet hem op het apparaat waarmee je uploadt. Het versienummer staat in de bestandsnaam, bijvoorbeeld `avnav-scalebar-double-uom-1.0.1.zip`.
2. Tik op **Menu**, kies **Plugins** en tik op **Upload**. Kies de nieuwe zip.
3. AvNav meldt "plugin … already exists" en vraagt "Update the existing plugin?". Tik op **Ok**. De map in de zip heet altijd `scalebar-double-uom`, zodat AvNav hem als dezelfde plugin herkent.
4. AvNav laadt de nieuwe code automatisch. Rechtsboven in de titelbalk kan daarna een klein icoontje van een bestandje met accolades { } (het "herlaad-icoontje") verschijnen:

   ![Herlaad-icoontje](plaatjes/icoon-herladen.png)

   AvNav laat daarmee weten dat er plugin-code is veranderd. Tik je erop, dan vraagt AvNav of je nu wilt herladen ("Reload?"). Dat is aan te raden, maar het hoeft niet meteen.

Controleer de versieaanduiding door op `user-scalebar-double-uom` te tikken op de Plugins-pagina. De versie staat ook in `plugin.json` in de zip.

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

## Problemen oplossen

De meeste problemen zitten in de layout-stappen. Zoek je situatie op in de tabel.

| Wat je ziet | Oorzaak | Oplossing |
| --- | --- | --- |
| Er zijn heel veel system-layouts. Welke moet ik bewerken? | Je hoeft er geen te kiezen. | Tik op **Edit** in de knoppenbalk. Dat werkt altijd op de layout onder **Current**. |
| Venster "ReadOnly, select a new name" | Je huidige layout is een system-layout. | Typ een eigen naam zonder punt. AvNav maakt een kopie `user.<naam>`. |
| Wat is "de rode rand om de kaart"? | Zo laat AvNav zien dat je in de bewerkmodus zit. | De hele pagina wordt iets kleiner, met een rode lijn eromheen en andere knoppen. Dat is normaal. |
| Ik zie geen knop On Map | Je zit niet in de bewerkmodus, of het scherm is te klein en de knop staat achter **More**. | Ga naar **Menu** → **Layouts** → **Edit**. In de bewerkmodus staat **On Map** onderaan in de knoppenbalk, of achter **More**. |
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

Zonder zip-plugins kun je de schaalbalk toevoegen door de inhoud van [`legacy/scalebar-user.js`](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/blob/main/legacy/scalebar-user.js) onderaan het bestand `user.js` te plakken en AvNav te herstarten. Daarna voeg je de widget **ScaleBar_km_m_nm_yd** toe in de layout-editor. Waar je `user.js` vindt en hoe de layout-editor werkt, verschilt per oude AvNav-versie; kijk daarvoor in de documentatie van jouw versie. Deze route is niet getest.

Gebruik niet de plugin en user.js tegelijk, anders zie je twee balken.

## Vragen en meldingen

Heb je een vraag, werkt iets niet, of heb je een idee? Gebruik de pagina [Discussions](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/discussions) van deze plugin.

- **Lezen** kan iedereen, ook zonder account.
- **Een vraag stellen of reageren** kan alleen met een (gratis) GitHub-account. Een account maak je aan op [github.com/signup](https://github.com/signup).
- Vermeld in je bericht je AvNav-versie, je apparaat (bijvoorbeeld Android-tablet of Raspberry Pi) en de versie van de plugin. Een screenshot helpt veel.

## Technische achtergrond en versiegeschiedenis

De schaalbalk is een AvNav map widget. AvNav roept hem aan bij elke hertekening van de kaart.

- **Meting:** de plugin rekent twee punten op 100 pixels afstand van elkaar om naar lengte- en breedtegraad, en berekent daartussen de grootcirkelafstand. Is de kaart niet gedraaid, dan meet hij op de hoogte van de balk. Anders meet hij in het kaartmidden.
- **Ronde waarden:** de plugin kiest de grootste waarde uit de reeks 1, 2, 5 × 10ⁿ die binnen de maximale balklengte past. Omrekening: 1 nm = 1852 m, 1 yd = 0,9144 m, 1 ft = 0,3048 m.
- **Weergave:** de balk is een klein HTML-element over de kaart, niet getekend in de kaart zelf. Daardoor blijft hij horizontaal als de kaart draait.
- **Geen schaalgetal (1:xxxx):** zo'n getal hangt af van de fysieke schermgrootte, en die kan de plugin niet betrouwbaar bepalen. De balk zelf klopt wel altijd.

### Versies

| Versie | Wijzigingen |
| --- | --- |
| 1.1.0 (13 december 2026) | Nieuwe instelling Over hidden buttons. Posities rechts blijven vrij van knoppen die over de kaart liggen. |
| 1.0.0 (9 december 2026) | Nieuwe namen: plugin scalebar-double-uom, widget ScaleBar_km_m_nm_yd. Engelse instellingen met uitleg. Positie auto naast de widget-panelen. Instelbare omschakeling naar m en yd, kleur en dikte. Volgt de AvNav-schakelaar Show User/Plugin objects. |
| 20261208.3 | Standaard transparant met een licht randje; instelling background; standaard offsetX 150 en offsetY 20. |
| 20261208.2 | Dunne balken tegen elkaar; streepjes bij 0, halverwege en aan het eind; km boven en nm onder; yards als standaard. |
| 20261208 | Eerste plugin-versie (zip). |

### Licentie en broncode

De plugin valt onder de MIT-licentie, © 2026 teesix. Je mag de code vrij gebruiken, aanpassen en verspreiden, zolang de copyrightvermelding en de licentietekst erbij blijven. De software wordt geleverd zonder garantie. De volledige tekst staat in [LICENSE](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/blob/main/LICENSE).

De broncode, het bouwscript en de releases staan in deze repository: [teesix/avnav-scalebar-double-uom-full-zoom](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom). Nieuwe versies vind je onder [Releases](https://github.com/teesix/avnav-scalebar-double-uom-full-zoom/releases).

### Bronnen

- [AvNav-broncode en nieuwe documentatie (map newDoc)](https://github.com/wellenvogel/avnav)
- [Release 20261102: zip-plugins, ook op Android](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/installation/versions/20261102.md)
- [Plugins: installatie en opbouw van een zip](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/plugins.md)
- [User JavaScript en map widgets](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/special/userjs.md)
- [Layouts en de layout-editor](https://github.com/wellenvogel/avnav/blob/master/newDoc/docs/en/base/layout.md)
