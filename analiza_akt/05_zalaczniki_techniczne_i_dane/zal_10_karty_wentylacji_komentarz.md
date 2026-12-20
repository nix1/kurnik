# Komentarz prawno-merytoryczny: Załącznik nr 10 — Karty katalogowe wentylacji (Big Dutchman BD 820, BD 730, BD-VC130)

## 1. Metadane

- **Postępowanie:** `ZOS.6220.10.2025.MJ` — Budowa 6 kurników (471 000 szt. brojlerów, 1 884 DJP), dz. nr `215` i `216/2`, obręb `0023 Modrzewek`, gm. Wolbórz.
- **Dział akt:** `05_zalaczniki_techniczne_i_dane`
- **Źródła pierwotne:**
  - [zal_10_karty_wentylacji_1.md](../../raport_oos_przetworzone/05_zalaczniki_techniczne_i_dane/zal_10_karty_wentylacji_1.md) (`zal 10 karty wntylacji CD (1).pdf`, 2 str. — kominy dachowe Big Dutchman `BD 820` i `BD 730`)
  - [zal_10_karty_wentylacji_2.md](../../raport_oos_przetworzone/05_zalaczniki_techniczne_i_dane/zal_10_karty_wentylacji_2.md) (`zal 10 karty wntylacji CD (2).pdf`, 1 str. — wentylator ścienny/szczytowy Big Dutchman `BD-VC130-3-1,50HP`)
- **Powiązane akty prawne:**
  - [Rozporządzenie hałasowe (t.j. Dz.U. 2014 poz. 112)](../../akty_prawne/05_rozp_halas_w_srodowisku_DU_2014_112.md) — Tabela 1 (50/40 dB i 55/45 dB)
  - [Prawo ochrony środowiska (t.j. Dz.U. 2026 poz. 1453)](../../akty_prawne/11_prawo_ochrony_srodowiska_DU_2026_1453.md) — art. 6 (zasada przezorności), art. 112, art. 144, art. 204
  - [Ustawa OOŚ (t.j. Dz.U. 2026 poz. 670)](../../akty_prawne/01_ustawa_oos_DU_2026_670.md) — art. 66 ust. 1 pkt 6–7 i ust. 5, art. 80 ust. 1
  - [Konkluzje BAT (IRPP) — Decyzja wykonawcza Komisji (UE) 2017/302](../../akty_prawne/03_konkluzje_bat_irpp_2017_302.md) — BAT 10 (hałas), BAT 28, BAT 32
  - [Kodeks postępowania administracyjnego (t.j. Dz.U. 2025 poz. 1691)](../../akty_prawne/10_kpa_DU_2025_1691.md) — art. 7, art. 77 § 1, art. 80

---

## 2. Tabela wad i rozbieżności

| Lp | Plik / strona / parametr | Zapis w aktach vs rzeczywistość / norma | Podstawa prawna | Waga |
| :-: | :--- | :--- | :--- | :---: |
| 1 | `zal_10_karty_wentylacji_1.md`, str. 1 — `BD 820` (`FC080-6ET`): **`LwA = 84 dB(A)`** vs model LEQ (`zal_18`): **`73,0 dB(A)`** | Karta katalogowa producenta Big Dutchman podaje wprost dla kompletnego komina dachowego `BD 820` poziom mocy akustycznej **`LwA = 84 dB(A)`** (przy 40 Pa). W modelu akustycznym LEQ (`zal_18a–18d`, 84 źródła punktowe nr 25–108) wpisano bezprawnie **`73,0 dB(A)`** — tj. **zaniżono moc akustyczną każdego z 84 kominów o 11 dB** (ponad 12-krotne zaniżenie energii akustycznej!). Tłumaczenie w raporcie (str. 202) „izolacyjnością akustyczną ścian i dachu 30 dB” jest fizycznie absurdalne — dźwięk wydobywa się bezpośrednio przez otwarte, niezadaszone kominy o średnicy `0,82 m` bez tłumików kanałowych. | art. 66 ust. 1 pkt 6–7 OOŚ; art. 112 i 144 POŚ; Tabela 1 Rozp. hałasowego (Dz.U. 2014 poz. 112); art. 77 § 1 i 80 KPA | **KRYTYCZNA** |
| 2 | `zal_10_karty_wentylacji_2.md`, str. 1 — `BD-VC130` (`60-25-4561`): **`Speed control: NC (Non-controllable)`**, **`LwA = 89 dB(A)`** | Karta katalogowa jednoznacznie wskazuje, że wentylatory szczytowe `BD-VC130` (`49 000 m³/h`, `LwA = 89 dB(A)`) **nie posiadają regulacji obrotów (`NC — Non-controllable`)**, tj. pracują wyłącznie w trybie 0/1 (pełna moc 89 dB albo całkowite wyłączenie). Wyklucza to jakąkolwiek cichszą pracę nocną na obniżonych obrotach; jednocześnie w modelu nocnym (`zal_18b`, `zal_18d`) przyjęto nierealistyczne `0,0 dB` (całkowite wyłączenie wszystkich 24 szt. w upalne noce) bez bilansu cieplnego dla 135–156 ton biomasy na halę. | art. 66 ust. 1 pkt 6–7 OOŚ; art. 6 POŚ (zasada przezorności); BAT 10 (UE 2017/302) | **KRYTYCZNA** |
| 3 | `zal_10_karty_wentylacji_1.md`, str. 1 — brak jakichkolwiek tłumików akustycznych w specyfikacji `BD 820` | Legenda kompletnego komina `BD 820` (poz. 1–7) obejmuje wyłącznie: lejek wlotowy PU, rurę `L = 1500 mm`, przedłużenie rury, pierścień, dyfuzor DPE, silnik z klapą oraz wentylator `FC080-6ET`. **Karta nie zawiera tłumika akustycznego ani okapu wyciszającego**, co ostatecznie obala możliwość przyjęcia `LwA = 73 dB(A)` zamiast katalogowych `84 dB(A)`. | art. 66 ust. 1 pkt 6–7 OOŚ; art. 77 § 1 KPA | **KRYTYCZNA** |
| 4 | `zal_10_karty_wentylacji_1.md`, str. 1 vs `zal_20` i `zal_3a–3c` — parametry przepływu i prędkości wyrzutu | Karta `BD 820` dla 20 Pa podaje `23 900 m³/h` i `12,6 m/s` (w `zal_20` wpisano `23 900 m³/h`, w `zal_3a` — `12,57 m/s`), lecz poziom `LwA = 84 dB(A)` podano przy 40 Pa (`21 530 m³/h`, `11,3 m/s`, `840 rpm`). Przy wyższych obrotach i przepływie (`856 rpm`, `23 900 m³/h`) moc akustyczna jest co najmniej równa `84 dB(A)` (lub wyższa). Ponadto brak charakterystyki częstotliwościowej (pasma oktawowe), wymaganej do rzetelnego obliczenia skuteczności ekranów 5 m (tłumienie dyfrakcyjne silnie zależy od widma niskoczęstotliwościowego wentylatorów osiowych!). | art. 66 ust. 1 pkt 6–7 OOŚ; PN-ISO 9613-2; art. 77 § 1 KPA | **WYSOKA** |
| 5 | `zal_10_karty_wentylacji_1.md`, str. 2 — zbędna karta `BD 730` + brak karty kierownicy pionowej dla `BD-VC130` | Załącznik zawiera kartę komina `BD 730` (`LwA = 84 dB(A)`, `18 540 m³/h`), który nie jest używany w 6 kurnikach (`BD 820`), natomiast **brakuje karty katalogowej kierownic pionowych** (odchylaczy strugi) mających być rzekomo jedyną różnicą między wariantem inwestorskim a „alternatywnym” — w tym brak danych o oporach przepływu (spadku prędkości wyrzutu i wydajności `BD-VC130`) oraz wzroście hałasu aerodynamicznego po zamontowaniu kierownicy. | art. 66 ust. 1 pkt 5–7 OOŚ; art. 77 § 1 KPA | **ŚREDNIA** |
| 6 | `zal_10_karty_wentylacji_2.md`, str. 1 — niezaktualizowana karta z `01/2014` (ErP 2013) | Karta wentylatora `BD-VC130` pochodzi ze stycznia 2014 r. (`Edition: 01/2014 -GB`, certyfikat `ERP 2013`). Brak potwierdzenia, że urządzenie spełnia aktualne wymogi ekoprojektu UE dla wentylatorów oraz wymogi efektywności energetycznej BAT 8 (UE 2017/302). | BAT 8 (UE 2017/302); art. 66 ust. 5 OOŚ | **ŚREDNIA** |

---

## 3. Szczegółowa analiza techniczno-prawna

### 3.1. Zaniżenie mocy akustycznej 84 kominów dachowych `BD 820` o 11 dB — kluczowy dowód w aktach
Zestawienie Załącznika nr 10 (`zal_10_karty_wentylacji_1.md`, str. 1) z tabelami danych wejściowych modelu akustycznego LEQ (`zal_18a–18d`) ujawnia najcięższy błąd fizyczno-obliczeniowy w całym raporcie OOŚ:
1. **Dane producenta (Zał. nr 10, str. 1):** Komin wyciągowy **Big Dutchman `BD 820`** z wentylatorem `FC080-6ET` (kod `60-47-9080`, regulacja Triac) ma katalogowy poziom mocy akustycznej **`LwA = 84 dB(A)`** (wartość zmierzona dla kompletnej konfiguracji komina — por. przypis `**measured under indicated configuration`).
2. **Dane wpisane do modelu LEQ (`zal_18a–18d`):** Dla wszystkich **84 kominów dachowych** (14 szt. × 6 kurników, źródła punktowe nr `25–108` na wysokości `Z = 6,9 m`) wpisano poziom mocy akustycznej **`PmA = 73,0 dB(A)`** — zarówno w porze dnia, jak i w porze nocy.
3. **Absurdalne uzasadnienie zaniżenia:** W raporcie OOŚ (str. 202) obniżenie o `11 dB` próbowano wytłumaczyć „izolacyjnością akustyczną ścian i dachu 30 dB”. Tymczasem w akustyce budowlanej i środowiskowej izolacyjność przegród dotyczy wyłącznie hałasu przenikającego *przez pełną przegrodę budowlaną* (ściany, dach), a **nie** hałasu emitowanego bezpośrednio do atmosfery przez **otwarty wylot kanału wentylacyjnego** o średnicy `0,82 m`! Co więcej, sam producent zmierzył `84 dB(A)` dla kompletnego komina (`BD 820`) bez tłumika akustycznego (poz. 1–7 legendy nie zawierają żadnego elementu tłumiącego).
4. **Skutek obliczeniowy (katastrofalne przekroczenie normy nocnej):**
   - W skali logarytmicznej zaniżenie o **`11 dB`** oznacza wprowadzenie do obliczeń zaledwie **7,9% rzeczywistej energii akustycznej** każdego wentylatora dachowego (`10^(-11/10) = 0,0794`).
   - W porze nocy wentylatory dachowe są jedynym istotnym źródłem hałasu fermy w modelu (wentylatory szczytowe wyzerowano do `0,0 dB`). Ponieważ już przy sztucznie zaniżonej mocy `73 dB(A)` wynik nocny w Pkt 3 (`zal_18d`, `z = 4,0 m`) wynosi **`39,3 dB`** (przy normie **`40,0 dB`** — margines zaledwie `0,7 dB`!), przywrócenie rzeczywistej, katalogowej mocy **`84 dB(A)`** podniesie poziom hałasu nocnego na terenach zabudowy mieszkaniowej jednorodzinnej o ok. **`+9 do +11 dB`**, tj. do poziomu **`~48–50 dB`** — co oznacza **rażące przekroczenie normy nocnej (40 dB) o ok. 8–10 dB**!
   - Zgodnie z art. 144 ust. 2 POŚ eksploatacja instalacji nie może powodować przekroczenia standardów jakości środowiska poza terenem zakładu, a przekroczenie norm hałasu stanowi bezwzględną przeszkodę do wydania pozytywnej DŚU i pozwolenia zintegrowanego.

### 3.2. Wentylatory szczytowe `BD-VC130` — brak regulacji obrotów (`NC`) i fikcja ich wyłączenia nocą
Karta katalogowa wentylatora ściennego **Big Dutchman `BD-VC130-3-1,50HP`** (`zal_10_karty_wentylacji_2.md`, str. 1) ujawnia dwa krytyczne fakty:
1. **Wysoka moc akustyczna i brak regulacji:** Każdy z 24 wentylatorów szczytowych (4 szt. × 6 kurników) generuje **`LwA = 89 dB(A)`** (`LpA = 64 dB(A)` w odległości 7 m) i ma wprost wpisane **`Speed control: NC (Non-controllable)`** — brak możliwości płynnej regulacji obrotów (falownika/triaka). Urządzenie może pracować wyłącznie z pełną mocą (`49 000 m³/h` przy 0 Pa, `45 200 m³/h` przy 20 Pa) albo być wyłączone.
2. **Nierealistyczne założenie całkowitego wyłączenia w porze nocy:**
   - W 6 tygodniu tuczu w jednej hali przebywa do `78 500` ptaków o masie końcowej `2,65–3,0 kg`, tj. ok. **135–156 ton żywej biomasy na halę** (w raporcie po częściowym uboju ok. 135 ton), generującej ogromne zyski ciepła jawnego i pary wodnej.
   - Podczas letnich nocy tropikalnych (temperatura zewnętrzna `20–25°C`, wysoka wilgotność) sama wentylacja dachowa (14 × `23 900 m³/h` = `334 600 m³/h`, tj. ok. `4,26 m³/h/szt.`) przy braku realnego chłodzenia (`Pad-cooling` w bilansie wodnym raportu to absurdalne `10 m³/rok` na całą fermę!) może nie wystarczyć do utrzymania mikroklimatu i zapobieżenia upadkom ptaków z przegrzania. W raporcie brak jakiegokolwiek **bilansu cieplno-wilgotnościowego** dowodzącego, że wentylatory szczytowe nie muszą pracować nocą.
   - Dodatkowo sama decyzja RDOŚ (`uzgodnienie_rdos.md`) jest wewnętrznie sprzeczna: pkt II.28 zakazuje pracy wentylatorów szczytowych w nocy, podczas gdy uzasadnienie na str. 9 wprost opisuje ich pracę jako **ciągłą w porze dnia i nocy**.

### 3.3. Brak charakterystyki widmowej (oktawowej) oraz danych dla kierownic pionowych
1. **Brak widma oktawowego (`63 Hz – 8 kHz`):** W kartach z Załącznika nr 10 podano wyłącznie sumaryczne `LwA`, bez rozkładu w 8 pasmach oktawowych wymaganego przez normę `PN-ISO 9613-2` do rzetelnego obliczenia tłumienia ekranów i pochłaniania przez powietrze/grunt. Dla dużych wentylatorów osiowych (`Ø 0,82 m` i `Ø 1,30 m`) istotną część energii stanowią niskie częstotliwości (`63–250 Hz`, długość fali `1,4–5,4 m` oraz składowe tonalne od przejścia łopatek), które uginają się nad 5-metrowym płotem (realne tłumienie ekranu rzędu zaledwie **`2–5 dB`** wobec `10–15 dB` dla wysokich tonów `1–4 kHz`). Zastosowanie domyślnej w LEQ pojedynczej częstotliwości zastępczej `500 Hz` systematycznie zawyża skuteczność ekranów i pochłaniania atmosferycznego.
2. **Brak karty katalogowej i rysunku kierownic pionowych (dostawek 90° na `BD-VC130`):** Kierownice są jedyną cechą różniącą wariant inwestorski od „alternatywnego”, a w aktach brak jakiejkolwiek ich dokumentacji technicznej, mimo trzech niepoliczonych skutków fizycznych:
   - **wzrost oporu przepływu (`ΔP`):** z samej karty `BD-VC130` w `zał. 10` wynika, że wzrost oporu z `20 Pa` do `50 Pa` obniża wydajność z `45 200` do `38 400 m³/h` (**−15%**), co obniża przyjętą w modelu powietrza/odorów prędkość wyrzutu (`9,46 m/s`) i pogarsza chłodzenie hali;
   - **hałas regenerowany w kolanie 90°:** zawirowania strugi przy dużej prędkości mogą podbijać hałas — tymczasem RDOŚ w uzasadnieniu (s. 9) bez żadnych pomiarów przyjął, że obudowy są *„pełniącymi również funkcję tłumików”*;
   - **sprzeczna wysokość wylotu:** `2,5 m` w modelu hałasu (Tab. 48) wobec `3,0 m` w modelu powietrza i w `pkt III.1 ppkt 2` postanowienia RDOŚ.

### 3.4. Bilans rzeczywistych mocy akustycznych całej fermy (analiza pod Fazę 2)

Zestawienie wartości przyjętych w `zał. 18` z wartościami katalogowymi (`zał. 10`) i standardami polskich operatów (ITB 338 / IOŚ / dyrektywa 2000/14/WE):

| Źródło hałasu | Model inwestora (`zał. 18`) | Prawidłowe `LwA` | Uwagi krytyczne |
| :--- | :---: | :---: | :--- |
| **84 wentylatory dachowe `BD 820`** (wys. `6,9 m`) | `73,0 dB` (razem `92,2 dB`) | **`84,0 dB(A)`** (razem **`103,2 dB`**) | Na s. 202 autor bezpodstawnie odjął izolacyjność dachu (`30 dB`) od otwartych kominów `Ø 0,82 m`; karta `zał. 10` mierzy `84 dB(A)` już dla kompletnego komina bez tłumika. |
| **24 wentylatory szczytowe `BD-VC130`** (wys. `2,5 m`) | Dzień `89,0 dB` (`102,8 dB`); noc `0,0 dB` | Dzień `89,0 dB(A)`; noc: brak bilansu cieplnego | Brak regulacji obrotów (`NC`); brak widma oktawowego i karty kierownicy pionowej. |
| **Kompresor / dmuchawa paszowozu `1 550 Nm³/h`** (`110 pasz1`) | `85,0 dB` (1 pkt na zachodzie, 16 h) | **`100–105 dB(A)`** (równoważnie w 8 h dla 1–2 h pracy: **`96–99 dB(A)`**) | Standard w polskich operatach: `105 dB(A)` (ciężarówka na s. 209 ma `100 dB`); paszowozy firm zewnętrznych; 1 pkt z dala od silosów przy `dz. 216/3`. |
| **Transport ciężarowy `R1`** | `100 dB` / auto; `81,8 dB` (2 auta/8 h) | `100 dB` jazda / `105 dB` ruszanie (ITB 338); dzień **`~88–92 dB`**, noc (1 h przy wywozie żywca) **`~95–100 dB`** | Ruch zaniżony 6–7×; brak ładowarki teleskopowej (`~100–104 dB`); brak zakazu nocnego transportu w RDOŚ. |
| **Agregat `109 agr`** (`60 kVA / 48 kW`) | `92,0 dB` (24 h/d) | `92–96 dB` (`60 kVA`); realny `250–400 kVA`: **`97–102 dB(A)`** | Zbyt mała moc dla 108 wentylatorów; w modelu włączony na stałe także w nocy. |
| **Hale `B1–B6`** | `L_wew = 81,9 dB`, `Ra = 30 dB` | `L_wew = 75–85 dB`, ale niższe `Ra` przez klapy wlotowe | Pominięto otwory wlotowe powietrza na ścianach bocznych. |

- **Łączna moc akustyczna fermy w dzień (`LAeq D`, 8 h):** wzrost z **`103,6 dB(A)`** do **`~106,5 dB(A)`** (`+2,9 dB`, prawie 2× więcej energii). Same 84 kominy dachowe (`103,2 dB` na wys. `6,9 m` — **ponad 5-metrowym ekranem!**) stają się głośniejsze niż wszystkie 24 szczytowe (`102,8 dB`), podnosząc hałas dzienny na `dz. 216/3` i „Osadzie Modrzewek” o ok. `+3 do +5 dB`.
- **Łączna moc akustyczna w nocy (`LAeq N`, 1 h, norma `40,0 dB`):** wzrost samych 84 kominów dachowych z `92,2 dB` (`95,1 dB` z agregatem) do **`103,2 dB(A)`** (`+8,1` do `+11,0 dB`) — co przy nocnym marginesie `0,7 dB` w `Pkt 3` (`39,3 / 40,0 dB`) daje przekroczenie normy nocnej o ok. `7–10 dB` (`~47–50 dB`), nawet bez wentylatorów szczytowych i nocnego transportu.
- **Kontrargumenty na możliwe odpowiedzi inwestora w Fazie 2:**
  - *„Triac zwolni wentylatory w nocy”:* brak danych `LwA` producenta dla niższych obrotów w `zał. 10`, w tropikalną noc (135–156 t biomasy/halę przy wyłączonych szczytowych) dachowe muszą pracować na 100%, a warunek RDOŚ `pkt III.1` nie ogranicza obrotów.
  - *„Zamontujemy tłumiki kanałowe w kominach”:* realne tłumiki `Ø 820 mm` dają zwykle `5–8 dB` (rzadko `10 dB`), zwiększają opory przepływu (spadek wydajności → częstsze załączanie szczytowych `89 dB`) i nie figurują dziś w `zał. 10`, raporcie ani w `pkt III.1` RDOŚ.

### 3.5. Zweryfikowane źródła katalogowe producentów (dowody porównawcze pod Fazę 2)

1. **Big Dutchman Polska — aktualny katalog *„Kominy wyciągowe”* (wyd. `pl 4/2026`, s. 6 i 8):**
   - Źródło: `https://cdn.bigdutchman.com/fileadmin/content/egg-poultry-pig/products/pl/Chow-drobiu-Hodowla-trzody-Systemy-sterowania-mikroklimatem-Exhaust-air-chimneys-Big-Dutchman-pl.pdf`
   - Dla kominów `Ø 820 mm` (`CL 820`, nowszy odpowiednik `BD 820` ze śmigłami sierpowymi `FF080`): `FF080-6ET` (`19 600 m³/h @ 20 Pa`) = **`80 dB(A)`**, `FF080-6DT` (`20 100 m³/h`) = **`80 dB(A)`**, a jedyny model o wydajności odpowiadającej raportowi (`23 600 m³/h @ 20 Pa` vs `23 900 m³/h`) — **`FF080-ZIT` (ECblue)** — ma **`84 dB(A)`**! Poziom `71–75 dB(A)` występuje w katalogu **wyłącznie** dla mniejszych kominów `CL 600` (`FF063`, `12 200–15 000 m³/h`).
   - Katalog potwierdza też (s. 6), że rura kominowa `BD-VC` (30 mm) sama w sobie jest elementem standardowego komina objętego pomiarem fabrycznym `84 dB(A)` w `zał. 10` — bez dodatkowego tłumienia `30 dB` od dachu.
2. **Ziehl-Abegg AG — katalog *„Axialventilatoren für die Stall-Lüftung”* (s. 8, `DL 2.5`):**
   - Źródło: `https://catalog.vseventilatory.ru/catalogue/ziehl-abegg/2-catalogue-ziehl-abegg-axial-fans-fc-agro.pdf`
   - `FC080-6E_.6N.A7` (`1~230 V, 1,35 kW, 830 rpm, 23 000 m³/h @ 0 Pa / 21 200 m³/h @ 30 Pa`) i trójfazowy bliźniak `FC080-6D_.6K.A7` (`21 400 m³/h @ 30 Pa`): **`LpA = 55 dB(A)` w odl. `7 m`** (45° od osi wylotu, przypis 4) → odpowiada `LwA ≈ 80–84 dB(A)`. *(Dokładne widmo oktawowe `63–8000 Hz` Ziehl-Abegg udostępnia w kalkulatorze **FANselect** — wymaga rejestracji konta; w Fazie 2 należy żądać pełnego widma oktawowego od inwestora.)*
3. **Odpowiedniki wentylatorów szczytowych `Ø 1300 mm` (porównanie z `BD-VC130` `LwA = 89 dB` / `LpA = 64 dB @ 7 m`):**
   - **Vostermans `Multifan 130`:** `LpA = 65–67 dB(A)` @ 7 m → **`LwA ≈ 90–92 dB(A)`**.
   - **Munters `EM50` (BESS Lab / ISO 3744):** `LpA = 67,6–70,4 dB(A)` @ 7 m → **`LwA ≈ 92,5–95,3 dB(A)`**.
   - Katalogi Big Dutchman podają ponadto dla akcesoriów na `VC130`: osłona przeciwświetlna (*light trap*) obniża wydajność o **`10–12%`**, a sam dyfuzor stożkowy (cone) odpowiada za `10–15 Pa` zysku ciśnieniowego.
4. **Gardner Denver — oficjalna instrukcja sprężarki śrubowej na pojazdy silosowe `XK18` (`XK18-4990147011.pdf`, s. 3):**
   - Źródło: `https://cdn2.gung.io/otto-olsen/pim-item-concept/841-1005/XK18-4990147011.pdf`
   - Cytat dosłowny: *„Gardner Denver Drum Ltd's own tests show maximum noise levels for the XK18 should typically not exceed **94 dB(A)** in the worst case (1800 rpm, 2.2 bar g)”* — co dla poziomu mocy akustycznej całego zestawu rozładunkowego (dmuchawa + silnik ciężarówki na PTO) daje **`LwA ≈ 102–105 dB(A)`** (wobec `85 dB` w raporcie).

---

## 4. Gotowe tezy zarzutów do pisma (art. 33 OOŚ / SKO)

1. **Zarzut rażącego naruszenia art. 66 ust. 1 pkt 6–7 ustawy OOŚ, art. 112 i art. 144 POŚ oraz art. 7, 77 § 1 i 80 KPA — poprzez bezpodstawne i sprzeczne z kartą katalogową producenta (Załącznik nr 10) zaniżenie mocy akustycznej 84 wentylatorów dachowych `BD 820` z katalogowych `LwA = 84 dB(A)` do `73,0 dB(A)` w modelu LEQ (`zal_18`)**, przy użyciu fizycznie błędnego argumentu o „izolacyjności ścian i dachu 30 dB” mimo braku jakichkolwiek tłumików kanałowych w specyfikacji komina; przywrócenie rzeczywistej wartości `84 dB(A)` prowadzi do rażącego przekroczenia dopuszczalnego poziomu hałasu w porze nocy (`40 dB`) na terenach zabudowy mieszkaniowej o ok. `8–10 dB`.
2. **Zarzut naruszenia art. 66 ust. 1 pkt 6–7 ustawy OOŚ w zw. z art. 6 POŚ (zasada przezorności) i BAT 10 (UE 2017/302) — poprzez przyjęcie w modelu nocnym fikcji zerowej emisji (`0,0 dB`) dla 24 wentylatorów szczytowych `BD-VC130` (`LwA = 89 dB(A)`, brak regulacji obrotów `NC`)**, bez przedstawienia bilansu cieplno-wilgotnościowego hal dla upalnych nocy przy obsadzie ~135–156 ton biomasy na budynek i przy jednoczesnej sprzeczności w uzgodnieniu RDOŚ (zakaz w pkt II.28 vs praca ciągła dzień/noc na str. 9 uzasadnienia).
3. **Zarzut naruszenia art. 66 ust. 1 pkt 5–7 i ust. 5 ustawy OOŚ oraz BAT 8 (UE 2017/302) — poprzez niekompletność i nieaktualność kart katalogowych w Załączniku nr 10**, tj. brak widma oktawowego wentylatorów (kluczowego dla obliczeń ekranów 5 m), brak kart katalogowych kierownic pionowych (jedynej cechy rzekomego wariantu alternatywnego) oraz posłużenie się kartą `BD-VC130` ze stycznia 2014 r. (`ErP 2013`).
