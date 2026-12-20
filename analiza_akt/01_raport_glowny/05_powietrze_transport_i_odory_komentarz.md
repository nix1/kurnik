# Audyt prawno-merytoryczny — Część 05: Faza eksploatacji — zanieczyszczenie powietrza, transport i odory (Rozdz. 11.2.2, str. 145–199)

| Metadane | Wartość |
| :--- | :--- |
| **Dokument źródłowy** | [05_powietrze_transport_i_odory_s145_199.md](../../raport_oos_przetworzone/01_raport_glowny/czesci/05_powietrze_transport_i_odory_s145_199.md) (Rozdz. 11.2.2 raportu głównego OOŚ, wersja ujednolicona z 05.08.2026 r., **str. 145–199**, 55 stron) |
| **Sygnatura sprawy** | `ZOS.6220.10.2025.MJ` (Burmistrz Wolborza) |
| **Przedsięwzięcie** | Budowa 6 kurników o maksymalnej łącznej obsadzie początkowej 471 000 szt. brojlerów (1 884 DJP, 3 297 000 szt./rok) na dz. nr ewid. 215 i 216/2 obręb 0023 Modrzewek, gm. Wolbórz |
| **Zakres audytu** | Pełny audyt strona po stronie (**str. 145–199** — bez pominięcia żadnej strony): szorstkość terenu, emisja energetyczna (nagrzewnice LPG i agregat ON), emisja technologiczna (NH₃, H₂S, CH₄, N₂O, pyły), emisja niezorganizowana (transport, 19 zbiorników LPG, przeładunek obornika, silosy paszowe), parametry emitorów i modelowanie Operat FB (Tabele 35–46), dane meteorologiczne, tło i depozycja na OChK Doliny Wolbórki, stanowiska pomiarowe oraz oddziaływanie odorowe i skumulowane |
| **Ocena ogólna** | **KRYTYCZNA (DYSKWALIFIKUJĄCA)** — Rozdział 11.2.2 zawiera **17 poważnych grup uchybień** (w tym 11 o wadze KRYTYCZNEJ): 6–7-krotne zaniżenie transportu ciężkiego z wklejką *„przejazd przez stacje”*, fikcyjną i nieudowodnioną 65% redukcję odorów preparatem do szamb (BIOSAN KZ 2000), przekroczenia odorowe wykazane nawet przy tej redukcji i bez kumulacji, całkowite pominięcie emisji z przeładunku 6 594–8 007 Mg/rok obornika, pomylenie `0,1*D1` z `0,1*Da` w Tabeli 43, zniknięcie benzo(a)pirenu z tabel wyników, sprzeczność 84 nagrzewnic (`5,88 MW`) z bilansem gazu i brakiem standardów emisyjnych, 13–15-krotne zaniżenie emisji NOx i pyłu z agregatu ON, brak oceny depozycji 37,7 Mg NH₃/rok i 32,4 Mg pyłu/rok na OChK Doliny Wolbórki (20 m) oraz rażąco niepełną analizę skumulowaną (pominięcie chlewni na dz. 130, pyłów z `E124–E162`, `0 ou/szt.` dla 1 140 prosiąt). Raport w tej części **nie spełnia wymogów art. 66 ust. 1 pkt 1, 3b, 6–8 i ust. 5 OOŚ** i **nie może stanowić podstawy do wydania DŚU**. |
| **Powiązane akty prawne i opinie** | [Rozp. MŚ 2010/87 (wartości odniesienia i metodyka modelowania)](../../akty_prawne/06_rozp_wartosci_odniesienia_powietrze_DU_2010_87.md) · [Konkluzje BAT IRPP (Decyzja UE 2017/302)](../../akty_prawne/03_konkluzje_bat_irpp_2017_302.md) · [Prawo ochrony środowiska (t.j. Dz.U. 2026 poz. 1453)](../../akty_prawne/11_prawo_ochrony_srodowiska_DU_2026_1453.md) · [Ustawa OOŚ (t.j. Dz.U. 2026 poz. 670)](../../akty_prawne/01_ustawa_oos_DU_2026_670.md) · [KPA (t.j. Dz.U. 2025 poz. 1691)](../../akty_prawne/10_kpa_DU_2025_1691.md) · [Uchwała OChK Doliny Wolbórki Nr XXXI/613/12](../../akty_prawne/14_ochk_doliny_wolborki_uchwala_XXXI_613_12.md) · [Opinia Marszałka Woj. Łódzkiego z 25.11.2026 r.](../../raport_oos_przetworzone/02_opinie_i_uzgodnienia/opinia_marszalek.md) |

---

## 1. Tabela zbiorcza uchybień (str. 145–199)

| Lp | Strony raportu | Sekcja / Tabela | Problem / Niezgodność | Podstawa prawna | Waga |
| :-: | :--- | :--- | :--- | :--- | :---: |
| **1** | str. 145–146 | Wstęp 11.2.2, 11.2.2.1 (Szorstkość terenu) | Wadliwe wyznaczenie szorstkości terenu `z0 = 0,5` „dla 12 sektorów” zamiast średniej ważonej powierzchnią `Fc` w promieniu `50*hmax = 345 m` (zawyżenie udziału lasów do 25%, pominięcie zabudowy); sztuczne zawyżenie `z0` zaniża stężenia przy gruncie; pominięcie CO₂ mimo deklaracji na str. 145 | Zał. nr 3 pkt 2.3 (wzór 2.20, Tabela 4) Rozp. MŚ 2010/87; art. 66 ust. 1 pkt 6 OOŚ | **WYSOKA** |
| **2** | str. 146–148 | 11.2.2.2 (Nagrzewnice LPG, Tabela 33) | Brak podania liczby nagrzewnic; w Tabeli 37 przypisano pełną emisję nagrzewnicy 70 kW każdemu z 84 emitorów dachowych (= **5,88 MW** mocy cieplnej → naruszenie progu 1 MW MCP i 5 MW KOBiZE oraz 5-krotna sprzeczność z bilansem 19 zbiorników LPG); błędy jednostek (`kJ/m³` zamiast `kJ/kg`) i rozbieżność emisji BaP (`8,55E-7` vs `8,06E-10 Mg`) | art. 66 ust. 1 pkt 1 lit. c i pkt 6 OOŚ; art. 145 POŚ; Rozp. MK z 24.09.2020 r. ws. standardów emisyjnych | **KRYTYCZNA** |
| **3** | str. 148–149 | 11.2.2.2 (Agregat ON `En4`/`E121`, Tab. 34a–b) | **13–15-krotne zaniżenie emisji NOx i pyłu** (zastosowano wskaźniki KOBiZE dla kotłów olejowych zamiast silników spalinowych); sprzeczność parametrów emitora (`h = 5 m, Ø 0,15 m` na str. 148 vs `h = 1 m, Ø 0,1 m, v = 0,5 m/s, T = 293 K` w Tab. 35–37); rażąco niedoszacowana moc agregatu (`48 kW` dla 108 wentylatorów); wklejka `En4` i *„emisja gazu”* | art. 66 ust. 1 pkt 1 lit. c i pkt 6 OOŚ; Zał. nr 3 Rozp. MŚ 2010/87; art. 77 § 1, 80 KPA | **KRYTYCZNA** |
| **4** | str. 149–151 | 11.2.2.3 (Pasza, obornik, NH₃) | Nieuprawnione zastosowanie wskaźnika `0,08 kg NH₃/szt./rok` (BAT 32 Tab. 3.2 dotyczy **wyłącznie brojlerów ≤ 2,5 kg**, a 2/3 obsady tuczone jest do **2,8–3,0 kg**); zaniżenie bilansu azotu przez manipulację obsadą (`78 000` zamiast `78 500`) i zawyżenie obornika (`2,0` zamiast `1,7 kg/szt.` — Marszałek pkt 9–10); 7-krotny błąd ilości ściółki (`0,5 kg/rok`); brak wzoru i sprzeczność z BAT 32 | BAT 32 Tabela 3.2 (Decyzja UE 2017/302); art. 204 ust. 1 POŚ; art. 66 ust. 5 OOŚ; Opinia Marszałka pkt 4–5, 9–10 | **KRYTYCZNA** |
| **5** | str. 152–153 | 11.2.2.3 (H₂S, CH₄, N₂O, pył ogółem, PM10/PM2,5) | Zaniżenie H₂S (8% od zaniżonego NH₃); **całkowite pominięcie wyliczonych gazów cieplarnianych** (`9,80 Mg CH₄/rok` i `15,07 Mg N₂O/rok` ≈ 4 500 Mg CO₂e) w Tabelach 37 i 46; niespójność obsady dla pyłu ogółem (`78 000 szt.`) vs PM10/PM2,5 (`78 500 szt.` — Marszałek pkt 6); zaniżenie masy ptaków (`2 kg` zamiast `2,6–3,0 kg`); wklejka *„metanu”* w sekcji N₂O | art. 66 ust. 1 pkt 6 i 6a OOŚ; art. 77 § 1, 80 KPA; Opinia Marszałka pkt 6, 10 | **WYSOKA** |
| **6** | str. 154 | 11.2.2.4 (Transport samochodowy) | **6–7-krotne zaniżenie ruchu ciężarowego** (~`301 pojazdów/rok` zamiast realnych **`1 850–2 300 ciężarówek/rok`** wynikających z własnych danych raportu); dwukrotna wklejka ***„przejazd przez stacje”***; wskaźniki z 1993 r. z 10-krotnymi błędami przeliczeń; przyjęcie **emisji średniorocznej jako maksymalnej godzinowej** w Tab. 37 (`E123`); brak wtórnego pylenia z dróg i spalin ładowarek | art. 66 ust. 1 pkt 1 lit. c, pkt 6 i 8 OOŚ; § 4 i Zał. nr 3 Rozp. MŚ 2010/87; art. 77 § 1, 80 KPA | **KRYTYCZNA** |
| **7** | str. 154 | 11.2.2.4 (19 zbiorników LPG i ucięty przeładunek obornika) | **Ucięta sekcja „Emisja z przeładunku obornika”** — pod nagłówkiem brak tekstu, obliczeń i emitorów w Tab. 35–37 (całkowite pominięcie emisji z załadunku i wywozu `6 594–8 007 Mg/rok` obornika mimo deklaracji na str. 189); brak analizy progu ZZR (`50 Mg`) dla 19 zbiorników LPG (`~59,1 Mg` przy 85%) i sprzeczność 152 tankowań z bilansem transportu i nagrzewnic | art. 66 ust. 1 pkt 1 lit. g, pkt 6 OOŚ; art. 248 POŚ; art. 77 § 1 KPA | **KRYTYCZNA** |
| **8** | str. 155 | 11.2.2.5 (Silosy paszowe) i brak 11.2.2.6 | Sprzeczność techniczna: rzekome filtry `≤ 20 mg/Nm³` to na tej samej stronie ***„worek jutowy”*** na rurze `h = 1 m`; tylko 6 emitorów dla 12 silosów; nieracjonalny rozdział czasu pracy (`5 × 50 h` + `1 × 84 h` dla `E167`); brak całego podrozdziału `11.2.2.6` | art. 66 ust. 1 pkt 1 lit. c i pkt 6 OOŚ; art. 77 § 1, 80 KPA | **WYSOKA** |
| **9** | str. 156–159 | 11.2.2.7 (Tabele 35 i 36 — parametry emitorów) | Zdublowany symbol `E121` (załadunek paszy i agregat); brak 12 usuniętych emitorów szczytowych (`E89–90`, `E95–96` itd. — 4 zamiast 6 na halę); luka `E124–E162` (39 emitorów chlewni bez pyłów); sztucznie zawyżone prędkości wylotowe (`14,16` i `12,96 m/s`) zaniżające imisję; **pozorny wariant alternatywny** (Tab. 36: zmiana tylko 1 z 4 szczytowych na `4B`) | Zał. nr 3 Rozp. MŚ 2010/87; art. 66 ust. 1 pkt 5–6 OOŚ; art. 81 ust. 1 OOŚ | **KRYTYCZNA** |
| **10** | str. 160–184 | 11.2.2.7 (Tabela 37 — wielkości emisji i podokresy pracy) | Błędny nagłówek Tab. 37 (brak danych wariantu alternatywnego); **sprzeczność pracy emitorów szczytowych**: `1 008 h` w 1 okresie (42 dni × 24 h) oznacza pracę **przez całą noc** (sprzeczne z tekstem *„w porze dnia”* i z modelem hałasu `0 h` w nocy!); jednoczesna emisja maks. z nagrzewnic zimowych i wentylacji letniej; brak opisu podokresów parzystych (`2, 4, 6, 8, 10, 12, 14` — przerwy technologiczne bez wywozu obornika) | Zał. nr 3 Rozp. MŚ 2010/87; art. 66 ust. 1 pkt 1 i 6 OOŚ; art. 77 § 1 KPA | **KRYTYCZNA** |
| **11** | str. 185–187 | 11.2.2.8 (Dane meteorologiczne Sulejów, Tab. 38–40) | Brak podania okresu (lat) danych meteorologicznych IMGW; **całkowite przemilczenie skrajnie niekorzystnej róży wiatrów**: >55% wiatrów z sektora S–W (SSE 15,21%, W 13,62%, SSW 10,46%, WSW 9,46%) znosi zanieczyszczenia i odory prosto na **zabudowę Modrzewka i OChK Doliny Wolbórki (20 m)**, przy **56,25% wiatrów słabych (1–3 m/s)** sprzyjających kumulacji przy gruncie | Zał. nr 3 Rozp. MŚ 2010/87; art. 66 ust. 1 pkt 6–8 OOŚ | **WYSOKA** |
| **12** | str. 188 | 11.2.2.8 (Tło powietrza — Tab. 41, brak oceny depozycji) | **Wysokie tło PM10 (`50%` normy) i PM2,5 (`60%` normy)** przy jednoczesnym pominięciu tła **benzo(a)pirenu** (w woj. łódzkim 200–400% normy) i braku daty/znaku pisma GIOŚ; **całkowity brak oceny depozycji amoniaku (`37,7 Mg/rok`) i pyłów (`32,4 Mg/rok`)** na OChK Doliny Wolbórki (20 m), mimo że `Sa(NH₃) = 18,28 µg/m³` (z tłem `23,28 µg/m³`) **6–23-krotnie przekracza poziom krytyczny NH₃ dla roślinności (`1–3 µg/m³`)** | art. 66 ust. 1 pkt 2, 2a, 6 OOŚ; art. 6, 144 POŚ; § 2–3 Uchwały OChK XXXI/613/12; Rozp. MŚ 2012/1031 (t.j. 2021/845) | **KRYTYCZNA** |
| **13** | str. 189–193 | 11.2.2.9–11.2.2.10 (Tabele 42–46 — wyniki modelowania) | **Rażący błąd w Tabeli 43**: w kolumnie `0,1*D1` wpisano wartości **`0,1*Da`** (pomylenie stężenia 1-godz. z rocznym!); **całkowite zniknięcie benzo(a)pirenu** z Tabel 43–45 mimo kwalifikacji do zakresu pełnego w Tab. 42; błędny nagłówek Tab. 45 (`D1 [ug/m3]` zamiast `%`); brak wyników dla wariantu alternatywnego i skumulowanego; brak sprawdzenia budynków > parterowych w `<10*h`; powołanie **uchylonego** Rozp. z 1.03.2018 r. ws. standardów emisyjnych; ucięty wzór `Rp = 10% *` (str. 193) | Zał. nr 3 pkt 3.1–3.2 Rozp. MŚ 2010/87; art. 66 ust. 1 pkt 6–8 OOŚ; art. 144 POŚ; art. 77 § 1, 80 KPA | **KRYTYCZNA** |
| **14** | str. 194–195 | Stanowiska pomiarowe i pusta str. 195 | Wewnętrzna sprzeczność ws. stanowisk na emitorach szczytowych (Marszałek pkt 1); brak dokładnej lokalizacji i propozycja wyłącznie „przenośnych stanowisk” (grozi odmową pozwolenia zintegrowanego — art. 221 ust. 2 pkt 2 i art. 147 ust. 4 POŚ); **pusta strona 195** (brakujący element raportu) | art. 147 ust. 4, art. 208 ust. 1, art. 221 ust. 2 pkt 2 POŚ; art. 82 ust. 1 pkt 1 lit. c OOŚ; Opinia Marszałka str. 2–3, 9, pkt 1 | **WYSOKA** |
| **15** | str. 196–197 | 11.2.2.11 (Odory — metodyka i progi wyczuwalności) | Bezprawna wymówka „braku ustawy odorowej” mimo wiążących **BAT 12–13**, art. 6 i 144 POŚ; brak Planu Zarządzania Zapachami (BAT 12); **zawyżenie progów wyczuwalności węchowej o 2–5 rzędów wielkości** (H₂S podano `304 µg/m³` zamiast `0,7–7 µg/m³`; p-krezol `600` zamiast `~0,05–1 µg/m³`; skatol `100` zamiast `~0,0005–0,01 µg/m³`); brak jakichkolwiek wyników tabelarycznych odorów w raporcie | art. 6, 144 POŚ; BAT 12–13 (Decyzja UE 2017/302); art. 66 ust. 1 pkt 6–8 i ust. 5 OOŚ | **WYSOKA** |
| **16** | str. 198–199 | 11.2.2.11 (Redukcja 65% BIOSAN KZ 2000, przekroczenia odorowe, pasy zieleni) | **Nieudowodniona 65% redukcja odorów** preparatem do szamb/gnojowicy (BIOSAN KZ 2000) na suchej ściółce (Marszałek pkt 11); **przekroczenia kryteriów odorowych na obiektach wrażliwych wykazane NAWET przy 65% redukcji i bez kumulacji** (Marszałek str. 3, 5, 9); brak jednostki `/s` we wskaźniku `0,12 ou/zwierzę/1kg` i zaniżenie masy brojlerów do `1,375 kg` (Marszałek pkt 7); pozorne „pasy zieleni” z 2–3-letnich sadzonek cisów/świerków (`2–4 m`); pomylenie *„standardów emisyjnych”* z wartościami odniesienia (str. 199) | art. 6, 144, 204 ust. 1 POŚ; BAT 12–13, BAT 28, BAT 32 (Decyzja UE 2017/302); art. 66 ust. 1 pkt 6–8 OOŚ; Opinia Marszałka str. 3, 5, 9, pkt 7, 11 | **KRYTYCZNA** |
| **17** | str. 198–199 | 11.2.2.11 (Analiza skumulowana powietrza i odorów) | **Rażąco wadliwa i niepełna analiza skumulowana**: (a) pominięcie chlewni inwestora na **dz. 130** (Marszałek pkt 18), (b) pominięcie **pyłów z 39 emitorów chlewni `E124–E162`** (Marszałek pkt 13), (c) absurdalne **`0 ou/szt.` dla 1 140 prosiąt** w porodówce (Marszałek pkt 12), (d) pominięcie odorów z płyty obornikowej i zbiorników gnojowicy (Marszałek pkt 17), (e) sprzeczność 12 vs 3 budynki chlewni i fałszywe *„w trakcie realizacji”* (Marszałek pkt 11, 14–16), (f) pominięcie ferm w Stanisławowie i Modrzewku (dz. 191/9, 198/3) | art. 66 ust. 1 pkt 3b, pkt 6–8 OOŚ; art. 7, 77 § 1, 80 KPA; Opinia Marszałka pkt 11–18 | **KRYTYCZNA** |

---

## 2. Szczegółowe komentarze strona po stronie (str. 145–199)

---

### Pkt 1. Wstęp do Rozdz. 11.2.2 i wadliwe wyznaczenie szorstkości terenu `z0` (str. 145–146)

- **Lokalizacja w raporcie:**
  - **Str. 145 (Rozdz. 11.2.2):** Wskazano, że ze spalania gazu LPG i paliw w pojazdach emitowany jest m.in. **dwutlenek węgla (CO₂)**, emitory silosów wyposażone będą w *„filtry o skuteczności odpylania 20 mg/Nm³”*, a w odległości `50 × 6,9 m = 345 m` znajdują się *„pola uprawne, drogi, inne fermy oraz tereny leśne”*.
  - **Str. 146 (Rozdz. 11.2.2.1):** *„Średnia wartość współczynnika Zo dla 12 sektorów róży wiatru w zasięgu 50hmax= 345 m: Pola – 0,035 (5/12), Łąki – 0,02 (4/12), Lasy – 2 (3/12). Średni współczynnik aerodynamicznej szorstkości terenu wynosi Zo = 0,5.”*
- **Analiza merytoryczna:**
  1. **Niezgodna z rozporządzeniem metoda wyznaczenia `z0`:** Zgodnie z **Załącznikiem nr 3 pkt 2.3 (wzór 2.20)** do Rozporządzenia MŚ z 26.01.2010 r. (`Dz.U. 2010 nr 16 poz. 87`), współczynnik aerodynamicznej szorstkości terenu `z0` wyznacza się w okręgu o promieniu `50 × hmax` jako **średnią ważoną powierzchnią (`Fc`)** poszczególnych typów pokrycia terenu, a nie przez arbitralne przypisanie ułamków „12 sektorów róży wiatru” bez jakiejkolwiek mapy pokrycia terenu i pomiaru powierzchni.
  2. **Sztuczne zawyżenie `z0` zaniżające wyniki imisji:** Autor przypisał lasom (`z0 = 2,0`) aż **25% obszaru (`3/12`)**, co samo w sobie wygenerowało wynik `0,50` (dokładnie: `5/12×0,035 + 4/12×0,02 + 3/12×2,0 = 0,521` → zaokrąglone w dół do `0,5`), całkowicie pomijając przy tym wskazane na str. 145 drogi, inne fermy i zabudowę. W rzeczywistości w promieniu 345 m od działek 215 i 216/2 dominują otwarte grunty rolne (`z0 = 0,02–0,035`). Przyjęcie `z0 = 0,5` (wartość odpowiadająca w Tabeli 4 **zwartej zabudowie wiejskiej lub niskiej zabudowie miejskiej**) sztucznie zwiększa w modelu Gaussa współczynniki dyfuzji pionowej i poziomej (`σy, σz`), co **systematycznie zaniża obliczone stężenia maksymalne (`Smm`) i średnioroczne (`Sa`) przy powierzchni gruntu**.
  3. **Pominięcie CO₂:** Mimo wymienienia na str. 145 dwutlenku węgla jako substancji emitowanej ze spalania LPG i pojazdów, w całym rozdziale 11.2.2 **nie wyliczono wielkości jego emisji**.
- **Podstawa prawna:**
  - [Rozp. MŚ 2010/87](../../akty_prawne/06_rozp_wartosci_odniesienia_powietrze_DU_2010_87.md): **§ 5**, **Załącznik nr 3 pkt 2.3 (wzór 2.20, Tabela 4)**.
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 6 i 6a** (obowiązek rzetelnego określenia przewidywanego oddziaływania na powietrze i klimat).
- **Gotowa teza zarzutu:**
  > *Współczynnik aerodynamicznej szorstkości terenu `z0 = 0,5` (str. 146) wyznaczono z naruszeniem Załącznika nr 3 pkt 2.3 (wzór 2.20) Rozporządzenia MŚ z dnia 26 stycznia 2010 r. — bez mapy pokrycia terenu i obliczenia powierzchni `Fc`, arbitralnie przypisując lasom 25% okręgu `345 m`. Sztuczne zawyżenie szorstkości terenu (odpowiadającej zwartej zabudowie wiejskiej zamiast otwartych pól) prowadzi do zaniżenia obliczonych stężeń zanieczyszczeń przy powierzchni gruntu w modelu Operat FB.*

---

### Pkt 2. Emisja energetyczna z nagrzewnic LPG — brak liczby urządzeń, sprzeczność 84 nagrzewnic (`5,88 MW`) i błędy rachunkowe (str. 146–148)

- **Lokalizacja w raporcie:**
  - **Str. 146–148 (Rozdz. 11.2.2.2, Tabela nr 33):** Obliczono emisję dla **jednej nagrzewnicy 70 kW** na gaz propan-butan (czas pracy `4 032 h/rok`, zużycie `5,77 kg/h`, `0,265132 GJ/h`): `SO₂ = 0,428 kg/rok`, `NO₂ = 42,8 kg/rok`, `CO = 32,1 kg/rok`, `pył = 0,535 kg/rok`, `BaP = 8,55E-7 kg/rok`.
  - **Powiązanie z Tabelą 37 (str. 160–178) i Tabelą 46 (str. 193):** Pełną emisję jednej nagrzewnicy 70 kW wpisano do **każdego z 84 emitorów dachowych (`E1–E84`)**.
- **Analiza merytoryczna:**
  1. **Rażąca sprzeczność mocy cieplnej i liczby nagrzewnic:** W całym rozdziale 11.2.2.2 (str. 146–148) **nie podano, ile nagrzewnic planuje się zainstalować** w każdym kurniku ani na całej fermie. Tymczasem w Tabeli 37 (str. 160–178) do **każdego z 84 emitorów dachowych** przypisano pełną emisję pojedynczej nagrzewnicy 70 kW (`NO₂ = 0,0428 Mg/rok`, `CO = 0,0321 Mg/rok`, `SO₂ = 0,00043 Mg/rok`), co daje w Tabeli 46 (str. 193) `84 × 0,0428 = 3,595 Mg NO₂/rok` (+ auta `0,1045` + agregat `0,0039` = `3,70 Mg/rok`). Oznacza to, że model Operat FB przyjął **84 nagrzewnice o łącznej mocy cieplnej `5,88 MW` (`5 880 kW`)**!
  2. **Naruszenie progów prawnych MCP / KOBiZE i 5-krotna sprzeczność z bilansem LPG:**
     - Przy mocy `5,88 MW` przekroczono próg `5 MW`, dla którego w ogóle wolno stosować powołane na str. 146 wskaźniki KOBiZE (*„dla źródeł o nominalnej mocy cieplnej do 5 MW”*), a ponadto źródła spalania o mocy `≥ 1 MW` (MCP) podlegają **standardom emisyjnym** (wbrew twierdzeniu ze str. 193!).
     - 84 nagrzewnice pracujące po `4 032 h/rok` przy zużyciu `5,77 kg/h` spaliłyby **`1 954 Mg LPG/rok`** — tymczasem na str. 154 dla 19 zbiorników LPG przyjęto `8 tankowań/rok`, co daje maksymalnie ok. `389 Mg LPG/rok` (**5-krotna sprzeczność wewnętrzna bilansu paliwa!**). Jeśli nagrzewnic jest faktycznie mniej (np. po 4 na halę = 24 szt.), to dane wejściowe do modelu Operat FB zostały błędnie zmultiplikowane metodą kopiuj-wklej na 84 emitory.
  3. **Błędy jednostek i rachunkowe:** Na str. 147 wartość opałową `Wu` opisano jako `[kJ/m³]` zamiast `[kJ/kg]`, a moc `Q = 70 kW = 252 000 kJ` (brak `/h`). Dla **benzo(a)pirenu** w Tabeli 33 wyliczono `0,0000008 g/GJ × 0,265132 GJ/h = 2,121×10⁻¹⁰ kg/h` (wpisano `2,0×10⁻¹⁰` i `8,55×10⁻⁷ kg/rok = 8,55×10⁻¹⁰ Mg/rok`), podczas gdy w Tabeli 37 (str. 160) figurują inne wartości (`2,02×10⁻¹⁰ kg/h` i `8,06×10⁻¹⁰ Mg/rok`).
- **Podstawa prawna:**
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 1 lit. c i pkt 6**.
  - [Prawo ochrony środowiska](../../akty_prawne/11_prawo_ochrony_srodowiska_DU_2026_1453.md): **art. 145**, **art. 146a–146c** (standardy emisyjne dla średnich źródeł spalania paliw).
- **Gotowa teza zarzutu:**
  > *Rozdział 11.2.2.2 nie określa liczby projektowanych nagrzewnic gazowych, a w modelu Operat FB (Tabela 37, str. 160–178) przypisano pełną emisję nagrzewnicy 70 kW każdemu z 84 emitorów dachowych, co implikuje łączną moc cieplną 5,88 MW (przekraczającą zakres zastosowanych wskaźników KOBiZE do 5 MW oraz próg 1 MW dla średnich źródeł spalania MCP) i pozostaje w 5-krotnej sprzeczności z bilansem paliwa LPG ze str. 154.*

---

### Pkt 3. Emisja z agregatu prądotwórczego ON — 13–15-krotne zaniżenie NOx i pyłu, sprzeczne parametry emitora i zaniżona moc (str. 148–149)

- **Lokalizacja w raporcie:**
  - **Str. 148–149 (En4, Tabela nr 34a–34b):** Agregat `F.0060.IA.G` o mocy `48 kW / 60 kVA`, paliwo ON, max `106 h/rok`, `15 l/h` (`12,5025 kg/h`, `0,525105 GJ/h`), emitor **`h = 5 m n.p.t.`, średnica `0,15 m`**. Zastosowano wskaźniki *„UNOSU paliwa płynne”*: `SO₂ = 80 g/GJ`, `NO₂ = 70 g/GJ`, `CO = 30 g/GJ`, `pył = 2 g/GJ`, `BaP = 0,0001 g/GJ`.
  - **Powiązanie z Tabelami 35–37 (str. 157, 159, 183–184):** Emitor agregatu oznaczono jako **`E121`**, `h = 1 m`, średnica `0,1 m`, prędkość gazów **`0,5 m/s`**, temperatura gazów **`293 K` (20°C!)**.
- **Analiza merytoryczna:**
  1. **Rażące, 13–15-krotne zaniżenie emisji NOx i pyłu:** Do wyliczenia emisji ze stacjonarnego **silnika wysokoprężnego (Diesla)** autor zastosował wskaźniki KOBiZE `UNOSU paliwa płynne` przeznaczone dla **kotłów grzewczych** (`NO₂ = 70 g/GJ`, `CO = 30 g/GJ`, `pył = 2 g/GJ`). Tymczasem według metodyki KOBiZE / EMEP/EEA dla silników spalinowych Diesla (agregatów prądotwórczych) wskaźniki wynoszą ok. **`940–1 000 g/GJ` dla NOx** (ponad **13× więcej**!), **`130–250 g/GJ` dla CO** (**4–8× więcej**!) oraz **`28–30 g/GJ` dla pyłu PM** (**14–15× więcej**!). Zaniża to drastycznie stężenia 1-godzinne (`Smm`, `D1`) NO₂ i pyłu podczas pracy agregatu.
  2. **Całkowita rozbieżność parametrów emitora:** Na str. 148 zadeklarowano emitor o wysokości **`5 m`** i średnicy **`0,15 m`**, a do modelu Operat FB (str. 157, 159, 183) wprowadzono emitor o wysokości **`1 m`**, średnicy **`0,1 m`**, prędkości wylotowej **`0,5 m/s`** i fizycznie absurdalnej temperaturze spalin **`293 K` (20°C)** (spaliny z silnika Diesla mają 650–800 K).
  3. **Niedoszacowanie mocy agregatu i wklejki:** Pojedynczy agregat `48 kW` nie jest w stanie zasilić awaryjnie 6 hal ze **108 wentylatorami** (84 dachowe + 24 szczytowe), systemami zadawania paszy, pojenia i oświetlenia dla 471 000 ptaków (realne zapotrzebowanie awaryjne takiej fermy to 250–500 kVA). Ponadto na str. 148 widnieją jawne wklejki: symbol `En4` (nieobecny w tabelach) oraz zdanie *„na podstawie danych dotyczących wielkości emisji **gazu**”* (mimo że agregat spala olej napędowy!). Jak wytknął **Marszałek (pkt 8)**, gęstość ON w raporcie jest niespójna (`0,8335 g/cm³` tu vs `0,084 g/cm³` w fazie likwidacji).
- **Podstawa prawna:**
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 1 lit. c i pkt 6**.
  - [Rozp. MŚ 2010/87](../../akty_prawne/06_rozp_wartosci_odniesienia_powietrze_DU_2010_87.md): **Załącznik nr 3** (wymóg rzetelnych parametrów emitora i emisji).
  - [KPA](../../akty_prawne/10_kpa_DU_2025_1691.md): **art. 77 § 1, art. 80**.
- **Gotowa teza zarzutu:**
  > *Emisję z agregatu prądotwórczego na olej napędowy (str. 148–149) zaniżono 13–15-krotnie dla NOx i pyłów wskutek błędnego zastosowania wskaźników KOBiZE dla kotłów olejowych zamiast silników spalinowych. Jednocześnie parametry emitora agregatu w tekście (`h = 5 m, Ø 0,15 m`) są sprzeczne z modelem Operat FB (`h = 1 m, Ø 0,1 m, T = 293 K`), a moc 48 kW jest technicznie nierealistyczna dla fermy z 108 wentylatorami.*

---

### Pkt 4. Emisja technologiczna amoniaku (NH₃) — naruszenie BAT 32 (masa > 2,5 kg) i manipulacja bilansem azotu (str. 149–151)

- **Lokalizacja w raporcie:**
  - **Str. 150:** Pasza: `5,7 kg/szt./cykl` (`39,9 kg/rok`), odjęto upadki `-500 szt.` → `78 000 szt.` (`52 000 szt.` do **3 kg** + `26 000 szt.` do **2 kg**) → `35,46 kg paszy/rok/stanowisko`. Obornik: *„Ilość przyjęta przy braku zachowaniu odpowiednich norm chowu - niezgodnych z BAT”*, a niżej: *„Maksymalna ilość obornika wytworzonego przy zaleceniach BAT: 2 kg/sztukę × 7 cykli = 14 kg/rok/sztukę”*. Ściółka: *„0,5 kg/zwierzę/rok”*.
  - **Str. 151:** Pod nagłówkiem `Wzór` puste pole. Wyliczenie: `EaNH4 = [[(35,46 * 0,205 * 0,16 * 0,68) - (14 * 0,0326)] * 0,165 * 1,22] = 0,067336 kg/szt./rok`. Następnie przyjęto `0,08 kg NH₃/stanowisko/rok` wg **Tabeli 3.2 Decyzji (UE) 2017/302**.
- **Analiza merytoryczna:**
  1. **Bezprawne zastosowanie wskaźnika BAT-AEL `0,08 kg NH₃/szt./rok` (Marszałek pkt 10):** Zgodnie z **Tabelą 3.2 Konkluzji BAT (BAT 32, Decyzja UE 2017/302)**, przedział BAT-AEL `0,01–0,08 kg NH₃/stanowisko/rok` dotyczy **wyłącznie brojlerów o końcowej masie do 2,5 kg**! Tymczasem inwestor planuje tucz **52 000 ptaków na halę (2/3 obsady!) do masy 2,8–3,0 kg** (str. 49 i 150). Dla ciężkich brojlerów emisja amoniaku jest istotnie wyższa — mechaniczne przyjęcie `0,08 kg/szt./rok` zaniża całkowitą emisję NH₃ z fermy (już przy `0,08` wynosi ona **`37,68 Mg/rok`**).
  2. **Manipulacja w bilansie białka i obornika (Marszałek pkt 9):**
     - W obliczeniach z rozdz. 9 (str. 90–91) przyjęto wytwarzanie obornika `1,7 kg/szt./cykl`, natomiast tu — z tego samego poradnika PRTR — przyjęto `2,0 kg/szt./cykl` (`14 kg/rok`). Ponieważ człon `Po × No%` jest we wzorze PRTR **odejmowany**, zawyżenie masy obornika sztucznie obniżyło wynik z **`0,081116 kg/szt./rok`** (przekroczenie `0,08`!) do `0,067336 kg/szt./rok` — co wprost wytknął Marszałek w pkt 9 opinii!
     - Dodatkowo odjęto z góry 500 szt. upadków i zaniżono zużycie paszy z `39,9` do `35,46 kg/rok/stanowisko`, choć na str. 150 i 155 dla silosów liczy się pełną obsadę `78 500 szt.` (`18 792,9 Mg paszy/rok`).
  3. **Błędy formalne i techniczne:** Brak samego wzoru na str. 151 (puste miejsce), niespójność jednostek w podstawieniu (Marszałek pkt 9), wewnętrzna sprzeczność opisów obornika (*„niezgodnych z BAT”* vs *„przy zaleceniach BAT”* na tej samej str. 150), 7-krotny błąd ilości ściółki (`0,5 kg/zwierzę/rok` zamiast ~`0,5 kg/szt./cykl`, tj. `3,5 kg/rok`) oraz brak w aktach przywoływanego „pliku kalkulacyjnego”. Ponadto — jak wytknął Marszałek (pkt 4–5) — w całym raporcie **całkowicie pominięto wykazanie spełnienia BAT 32** (wpisując błędnie BAT 31 dla niosek!).
- **Podstawa prawna:**
  - [Konkluzje BAT IRPP (Decyzja UE 2017/302)](../../akty_prawne/03_konkluzje_bat_irpp_2017_302.md): **BAT 32 i Tabela 3.2** (BAT-AEL `0,01–0,08 kg NH₃/stanowisko/rok` wyłącznie dla brojlerów o masie końcowej ≤ 2,5 kg).
  - [Prawo ochrony środowiska](../../akty_prawne/11_prawo_ochrony_srodowiska_DU_2026_1453.md): **art. 204 ust. 1** (obowiązek spełnienia BAT przez instalację IPPC).
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 6 i ust. 5**.
  - [Opinia Marszałka Woj. Łódzkiego](../../raport_oos_przetworzone/02_opinie_i_uzgodnienia/opinia_marszalek.md): **pkt 4, 5, 9 i 10 (str. 4)**.
- **Gotowa teza zarzutu:**
  > *Przyjęcie wskaźnika emisji amoniaku `0,08 kg/stanowisko/rok` (str. 151) jest nieuprawnione, gdyż Tabela 3.2 Konkluzji BAT (BAT 32, Decyzja UE 2017/302) ogranicza go wyłącznie do brojlerów o masie końcowej do 2,5 kg, podczas gdy 2/3 obsady fermy ma być tuczone do 2,8–3,0 kg. Jak wykazał Marszałek Województwa Łódzkiego (pkt 9–10 opinii), bilans azotu zawiera niespójne jednostki i zmanipulowaną masę obornika (`2,0` zamiast `1,7 kg/szt.`), której korekta podnosi emisję do `0,081116 kg/szt./rok` (ponad BAT-AEL).*

---

### Pkt 5. Emisja H₂S, CH₄, N₂O oraz pyłów (ogółem, PM10, PM2,5) — pominięcie GHG i niespójna obsada (str. 152–153)

- **Lokalizacja w raporcie:**
  - **Str. 152:** Siarkowodór (`8%` emisji NH₃ = `0,0064 kg/szt./rok`), metan (`26%` emisji NH₃ = `0,0208 kg/szt./rok`), podtlenek azotu (`0,032 kg N₂O/stanowisko/rok × 78 500 × 6 = 15 072 kg/rok`).
  - **Str. 153:** Pył ogólny: `4,9 mg/h/kg × 2 kg × 78 000 szt. = 0,7644 kg/h/kurnik` (`5 393,6064 kg/rok/kurnik`). Pył PM10/PM2,5: `0,025 kg/stanowisko/rok × 78 500 szt. = 1 962,5 kg/rok/kurnik` (przyjęto `PM2,5 = 100% PM10`, `37%` pyłu ogółem).
- **Analiza merytoryczna:**
  1. **Zaniżenie emisji H₂S (Marszałek pkt 10):** Ponieważ H₂S wyliczono jako stałe `8%` emisji amoniaku, każde zaniżenie wskaźnika NH₃ (Pkt 4) automatycznie zaniża emisję siarkowodoru (wyjątkowo toksycznego i odorowego gazu, dla którego nawet przy zaniżonej emisji `Smm = 10,13 µg/m³`, tj. ponad 50% normy `D1 = 20 µg/m³`).
  2. **Całkowite zniknięcie gazów cieplarnianych (CH₄ i N₂O) z bilansu łącznego:** Na str. 152 wyliczono ogromne emisje gazów cieplarnianych: **`9,80 Mg CH₄/rok`** (`0,0208 × 471 000`) oraz **`15,072 Mg N₂O/rok`** (co przy współczynniku GWP₁₀₀ = 273–298 odpowiada aż **~4 115–4 491 Mg CO₂e/rok** z samego N₂O, plus ~274 Mg CO₂e z CH₄!). Obie te substancje **całkowicie zniknęły** z Tabeli 37 (str. 160–184), Tabeli 46 (str. 193) oraz oceny wpływu na klimat (Rozdz. 11.4). Dodatkowo na str. 152 widnieje wklejka w sekcji *Podtlenek azotu*: *„Wielkość emisji **metanu** określa się na 11% wielkości emisji amoniaku”* oraz trzykrotne powtórzenie identycznego zdania o H₂S.
  3. **Niespójna obsada i zaniżona masa ptaków przy pyle (Marszałek pkt 6):** Pył ogólny policzono dla **`78 000 szt.`** i stałej masy **`2 kg`**, natomiast PM10/PM2,5 dla **`78 500 szt.`**. Przy rzeczywistej średniej masie końcowej `2,67 kg` (52 tys. × 3 kg + 26 tys. × 2 kg; na str. 49 średnia `2,6 kg`), emisja pyłu ogółem ze wzoru `4,9 mg/h/kg` rośnie proporcjonalnie o **30–34%** (z `32,4 Mg/rok` do **~`42–43 Mg/rok`**)!
- **Podstawa prawna:**
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 6 i 6a** (ocena oddziaływania na powietrze i klimat).
  - [KPA](../../akty_prawne/10_kpa_DU_2025_1691.md): **art. 77 § 1, art. 80**.
  - [Opinia Marszałka Woj. Łódzkiego](../../raport_oos_przetworzone/02_opinie_i_uzgodnienia/opinia_marszalek.md): **pkt 6 i 10 (str. 4)**.
- **Gotowa teza zarzutu:**
  > *Obliczenia emisji pyłu na str. 153 są wewnętrznie sprzeczne (przyjęto obsadę 78 000 szt. dla pyłu ogółem i 78 500 szt. dla PM10/PM2,5 — pkt 6 opinii Marszałka) oraz zaniżone przez przyjęcie masy ptaka 2 kg zamiast 2,6–3,0 kg. Z kolei wyliczone na str. 152 emisje gazów cieplarnianych (9,80 Mg CH₄/rok i 15,07 Mg N₂O/rok — równoważnik ok. 4,5 tys. Mg CO₂e/rok) całkowicie pominięto w zestawieniu łącznym (Tabela 46) i w ocenie wpływu na klimat.*

---

### Pkt 6. 6–7-krotne zaniżenie transportu samochodowego, wklejka „przejazd przez stacje” i fałszowanie emisji 1-godzinnej (str. 154)

- **Lokalizacja w raporcie:**
  - **Str. 154 (Rozdz. 11.2.2.4):** *„Planowane roczne spalenie paliwa na terenie działki inwestycji szacuje się na **1650,0 l paliwa = około 1375 kg** (...) Jeden pojazd spali na terenie inwestycji średnio **5,48 l** na (co jest wartością zawyżoną – **przejazd przez stacje** wynosi kilkaset metrów).”*
  - **Powiązanie z Tabelą 37 (str. 184, emitor `E123 P1 auta kurniki`):** Emisja maksymalna `kg/h` jest identyczna z emisją średnioroczną `kg/h` (np. `NO₂ = 0,01193 kg/h`, `pył = 0,000675 kg/h`).
- **Analiza merytoryczna:**
  1. **Rażące, 6–7-krotne zaniżenie ruchu pojazdów ciężarowych:** Z ilorazu `1 650 l / 5,48 l` wynika założenie zaledwie **`301 pojazdów rocznie`** (mniej niż 1 pojazd na dobę!). Tymczasem z **własnych danych raportu** wynika ruch rzędu **`1 850–2 300 ciężarówek rocznie`**:
     - dostawy paszy: `18 792,9 Mg/rok ÷ 24 Mg` (str. 155) = **`783 paszowozy/rok`** (min. `692` przy `16 598 Mg`);
     - wywóz żywca (ubój): `3 297 000 szt./rok ÷ 5 000–6 000 szt./zestaw` = **`550–660 ciężarówek/rok`**;
     - wywóz obornika: `6 594–8 007 Mg/rok ÷ 20–24 Mg` = **`275–400 ciężarówek/rok`**;
     - dostawy LPG: `19 zbiorników × 8 tankowań = 152` operacje podłączenia węża (str. 154), przy tankowaniu 5–8 zbiorników przez jedną dużą autocysternę = **`~35–50 autocystern/rok`**;
     - dowóz piskląt (`66–84`), wywóz ścieków (`~75–250 wozów asenizacyjnych/rok`), odbiór padliny, dostawy ściółki, obsługa/weterynaria (`150–250`).
     Oznacza to **6- do 7,5-krotne zaniżenie natężenia ruchu ciężkiego** i emisji spalin!
  2. **Kompromitująca wklejka z innego projektu:** Zapis *„**przejazd przez stacje** wynosi kilkaset metrów”* (powtórzony także w rozdz. 10 na str. 112) dowodzi bezkrytycznego przeklejenia obliczeń z raportu dla **stacji paliw / stacji obsługi**!
  3. **Sfałszowanie emisji maksymalnej 1-godzinnej (`kg/h`) w modelu Operat FB:** Emisję roczną z 301 pojazdów podzielono przez **`8 760 godzin w roku`** (np. `NO₂: 104,5 kg / 8760 h = 0,01193 kg/h`) i tę znikomą średnią wpisano w Tabeli 37 (str. 184) jako **emisję maksymalną godzinową**! W rzeczywistości transport na fermie drobiu ma charakter skrajnie skumulowany (podczas wyłapywania drobiu w nocy oraz wywozu obornika pracuje jednocześnie kilka ciężarówek i ładowarek na biegu jałowym i manewrach). Zaniża to stężenia 1-godzinne (`Smm`, `D1`) z transportu o **1–2 rzędy wielkości**.
  4. **Archaiczne wskaźniki z 1993 r., błędy rachunkowe i brak wtórnego pylenia:** Zastosowano pismo MOŚZNiL z **01.01.1993 r.**, myląc się przy tym o rząd wielkości w przeliczeniach `g/kg → kg/dm³` (np. dla węglowodorów aromatycznych i SO₂ `6 g/kg × 0,8335 = 0,005 kg/dm³`, a wpisano `0,055 kg/dm³`; dla pyłu `0,0036` zamiast `0,038 kg/dm³`). Całkowicie pominięto **wtórne pylenie (unos pyłu z dróg wewnętrznych i placów manewrowych)** oraz emisję spalin z ładowarek/ciągników przy załadunku obornika. Dodatkowo na str. 154 opisano emitor punktowy zastępczy (`h = 1 m, Ø 0,1 m`), a w Tabeli 35–37 wstawiono jeden emitor liniowy `E123` o długości `200,9 m` (nieobejmujący dróg do wszystkich 6 hal, 12 silosów i 19 zbiorników LPG).
- **Podstawa prawna:**
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 1 lit. c, pkt 6 i 8**.
  - [Rozp. MŚ 2010/87](../../akty_prawne/06_rozp_wartosci_odniesienia_powietrze_DU_2010_87.md): **§ 4 i Załącznik nr 3**.
  - [KPA](../../akty_prawne/10_kpa_DU_2025_1691.md): **art. 77 § 1, art. 80**.
- **Gotowa teza zarzutu:**
  > *Emisję niezorganizowaną z transportu (str. 154) zaniżono 6–7-krotnie, przyjmując ok. 301 pojazdów rocznie wobec realnych 1 850–2 300 ciężarówek wynikających z własnych danych raportu (pasza, żywiec, obornik, ścieki, LPG, pisklęta). Fragment zawiera jawną wklejkę z innego opracowania („przejazd przez stacje”), a wprowadzenie do Operat FB emisji średniorocznej (podzielonej przez 8 760 h) jako maksymalnej godzinowej całkowicie fałszuje ocenę stężeń 1-godzinnych `D1`.*

---

### Pkt 7. Emisja z 19 zbiorników LPG oraz ucięta, całkowicie pominięta emisja z przeładunku obornika (str. 154)

- **Lokalizacja w raporcie:**
  - **Str. 154 (dół strony):**
    - *„Emisja w trakcie napełniania zbiorników na gaz propan-butan (...) E roczna gazu = 30 g × 19 zbiorników × 8 tankowań = 4 560 g/rok. Emisja gazu jest tak znikoma, że pominięto ją w ogólnych obliczeniach w programie operat FB.”*
    - Bezpośrednio pod tym znajduje się osamotniony nagłówek: ***„Emisja z przeładunku obornika – emisja niezorganizowana (wariant literaturowy maksymalny)”*** — po którym następuje **pusta przestrzeń** i przeskok do str. 155 (`11.2.2.5. ZBIORNIKI MAGAZYNOWE PASZY`).
- **Analiza merytoryczna:**
  1. **Całkowite pominięcie emisji z przeładunku i wywozu 6 594–8 007 Mg/rok obornika:** Mimo że na str. 154 umieszczono nagłówek sekcji, a na str. 189 autor zapewnia, iż *„wywóz obornika”* stanowi jedno ze źródeł ujętych w obliczeniach, **w raporcie brakuje jakichkolwiek obliczeń emisji amoniaku, siarkowodoru, pyłów i odorów z usuwania i załadunku obornika** (42 operacje rocznie = 6 hal × 7 cykli przy szeroko otwartych bramach i pracy ładowarek!). W Tabelach 35–37 (str. 156–184) **nie istnieje ani jeden emitor przypisany do przeładunku obornika**. Tymczasem sam autor przyznaje na str. 196, że *„odory najintensywniej oddziałują na otoczenie w chwili przerzucania lub wzruszania obornika”*!
  2. **Błędy i przemilczenia ws. 19 zbiorników LPG:** Pominięto emisję chwilową (1-godzinną) węglowodorów podczas rozłączania węży; 152 tankowania rocznie kolidują z bilansem transportu (Pkt 6) i z rzekomymi 84 nagrzewnicami (Pkt 2). Przede wszystkim jednak przemilczano, że 19 zbiorników po 6 400 l (łącznie `121,6 m³`) przy standardowym maksymalnym napełnieniu 85% mieści **`~59,1 Mg LPG`** — czyli **przekracza próg `50 Mg` dla Zakładu o Zwiększonym Ryzyku (ZZR)** wystąpienia poważnej awarii przemysłowej (art. 248 POŚ)!
- **Podstawa prawna:**
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 1 lit. g, pkt 6 i 8**.
  - [Prawo ochrony środowiska](../../akty_prawne/11_prawo_ochrony_srodowiska_DU_2026_1453.md): **art. 248** (kwalifikacja ZZR dla gazu płynnego LPG ≥ 50 Mg).
  - [KPA](../../akty_prawne/10_kpa_DU_2025_1691.md): **art. 7, art. 77 § 1**.
- **Gotowa teza zarzutu:**
  > *Na str. 154 raport zawiera ucięty nagłówek „Emisja z przeładunku obornika – emisja niezorganizowana”, pod którym brak jakichkolwiek obliczeń i danych wejściowych. Całkowite pominięcie w modelu Operat FB emisji pyłów, amoniaku, siarkowodoru i odorów z załadunku i wywozu 6 594–8 007 Mg/rok obornika (42 operacje rocznie) czyni analizę jakości powietrza i odorów niekompletną i sprzeczną z deklaracją ze str. 189.*

---

### Pkt 8. Zbiorniki magazynowe paszy („worek jutowy” jako filtr 20 mg/Nm³) i brak rozdz. 11.2.2.6 (str. 155)

- **Lokalizacja w raporcie:**
  - **Str. 155 (Rozdz. 11.2.2.5):** Czas przeładunku `18 792,9 Mg/rok` = `334 h/rok`. Jednocześnie napisano: *„Rury odpowietrzające ze zbiorników skierowane będą do dołu (wysokość 1 m), a **wylot zabezpieczony filtrem w postaci worka jutowego**”*, a w następnym akapicie: *„Przyjęto urządzenia oczyszczające o skuteczności nie mniejszej niż **20 mg/Nm³**”* → `1 550 Nm³/h × 20 mg/Nm³ = 0,031 kg/h`.
  - **Przeskok numeracji:** Po `11.2.2.5` (str. 155) następuje od razu `11.2.2.7` (str. 156) — **brakuje całego podrozdziału `11.2.2.6`**.
- **Analiza merytoryczna:**
  1. **Sprzeczność techniczna („worek jutowy” ≠ certyfikowany filtr 20 mg/Nm³):** Zwykły worek jutowy zawieszony na rurze odpowietrzającej na wysokości 1 m **nie jest urządzeniem odpylającym o gwarantowanej skuteczności emisji `≤ 20 mg/Nm³`** (zwłaszcza dla drobnych frakcji pyłu PM10 i PM2,5). Brak jakiejkolwiek karty katalogowej, atestu filtracyjnego czy zobowiązania do montażu przemysłowych filtrów workowych z regeneracją.
  2. **Niespójna liczba emitorów i rozdział czasu pracy (str. 157, 183–184):** Dla 12 silosów (po 2 na każdy z 6 kurników) wprowadzono tylko **6 emitorów** (`E121, E163–E167`), z czego 5 otrzymało po `50 h/rok` (`0,00155 Mg`), a ostatni `E167` — **`84 h/rok`** (`0,002604 Mg`), co jest oczywistym, sztucznym „dopchnięciem” brakujących 34 godzin do ostatniego kurnika.
  3. **Brak podrozdziału `11.2.2.6`:** Kolejna luka redakcyjna potwierdzająca niestaranne kompilowanie raportu.
- **Podstawa prawna:**
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 1 lit. c i pkt 6**.
  - [KPA](../../akty_prawne/10_kpa_DU_2025_1691.md): **art. 77 § 1, art. 80**.
- **Gotowa teza zarzutu:**
  > *Założenie skuteczności odpylania silosów paszowych na poziomie ≤ 20 mg/Nm³ (str. 155) jest nieudowodnione i sprzeczne z opisem na tej samej stronie, wskazującym na zastosowanie zwykłego „worka jutowego” na wylocie rury odpowietrzającej. Ponadto w raporcie brakuje podrozdziału 11.2.2.6, a 12 silosów zamodelowano w 6 emitorach z nielogicznym podziałem czasu pracy (5 × 50 h + 1 × 84 h).*

---

### Pkt 9. Błędy w tabelach parametrów emitorów (Tabele 35 i 36) i pozorny wariant alternatywny (str. 156–159)

- **Lokalizacja w raporcie:**
  - **Str. 156–157 (Tabela 35 — Wariant inwestorski):** 84 emitory dachowe (`E1–E84`: `h = 6,9 m`, `Ø = 0,82 m`, `v = 14,16 m/s`, `T = 293 K`), 24 emitory szczytowe (`E85–E88`, `E91–E94`, `E97–E100`, `E103–E106`, `E109–E112`, `E115–E118`: `h = 3 m`, `Ø = 1,3 m`, `v = 12,96 m/s`, `T = 293 K`), 6 emitorów paszy, 1 agregat, 1 auta = 116 emitorów.
  - **Str. 158–159 (Tabela 36 — Wariant alternatywny):** Jedyna różnica względem Tabeli 35 to zmiana 6 emitorów szczytowych (po 1 z 4 na kurnik: `E85, E91, E97, E103, E109, E115`) z `3` na `4B` (wylot boczny).
- **Analiza merytoryczna:**
  1. **Zdublowany symbol emitora `E121`:** Na str. 157 i 159 (oraz 183) symbol `E121` nadano jednocześnie emitorowi `załadunek paszy kurniki` (`X = 89,1; Y = 238,4`) oraz `agregat kurniki` (`X = 104,7; Y = 211,2`), przy braku `E122`.
  2. **Luki w numeracji emitorów szczytowych i chlewni:** Brakuje 12 numerów emitorów szczytowych (`E89–90`, `E95–96`, `E101–102`, `E107–108`, `E113–114`, `E119–120` — po 2 na kurnik), co dowodzi usunięcia 1/3 wentylacji szczytowej bez weryfikacji bilansu wentylacyjnego latem dla 78 500 ciężkich brojlerów. Luka `E124–E162` (39 emitorów) odpowiada emitorom chlewni z modelu skumulowanego, dla których pominięto pył (zob. Pkt 17).
  3. **Sztucznie zawyżone prędkości wylotowe gazów (`v`):**
     - Dla kominów dachowych `Ø 0,82 m` (`A = 0,5281 m²`) prędkość `14,16 m/s` oznacza wydajność **`26 920 m³/h`** na pojedynczy wentylator (realnie dla wentylatorów Ø 820 mm przy oporach instalacji to `15 000–21 000 m³/h`, tj. `v ≈ 8–11 m/s`).
     - Dla wentylatorów szczytowych `Ø 1,3 m` (`A = 1,3273 m²`) prędkość `12,96 m/s` oznacza **`61 925 m³/h`** na wentylator (realnie dla Ø 1300 mm to `38 000–45 000 m³/h`, tj. `v ≈ 8–9,5 m/s`).
     - Zawyżenie prędkości wylotowej `v` **sztucznie zwiększa wyniesienie dynamiczne smugi `Δh`** w modelu Gaussa (Zał. nr 3 Rozp. MŚ 2010/87), co bezpośrednio **zaniża obliczone stężenia przy gruncie** na terenach sąsiednich!
  4. **Pozorny wariant alternatywny (Tabela 36):** Zmiana wyłącznie 1 z 18 wentylatorów w hali na wylot boczny `4B` (co w Operat FB zeruje wyniesienie pionowe i sztucznie pogarsza dyspersję) jest klasycznym **wariantem pozornym**, skonstruowanym wyłącznie po to, by wykazać wyższość wariantu inwestorskiego — z naruszeniem art. 66 ust. 1 pkt 5 OOŚ.
- **Podstawa prawna:**
  - [Rozp. MŚ 2010/87](../../akty_prawne/06_rozp_wartosci_odniesienia_powietrze_DU_2010_87.md): **Załącznik nr 3** (obliczanie wyniesienia dynamicznego `Δh`).
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 5–6**, **art. 81 ust. 1**.
- **Gotowa teza zarzutu:**
  > *Tabele 35 i 36 (str. 156–159) zawierają zdublowane oznaczenia emitorów (`E121`), niewyjaśnione usunięcie 12 emitorów szczytowych oraz zawyżone prędkości wylotowe gazów (`14,16 m/s` dla Ø 0,82 m i `12,96 m/s` dla Ø 1,3 m), które sztucznie zawyżają wyniesienie smugi `Δh` i zaniżają stężenia przy gruncie. Wariant alternatywny (Tabela 36), ograniczony do zdjęcia kierownicy na 1 z 18 emitorów na halę, ma charakter pozorny i narusza art. 66 ust. 1 pkt 5 ustawy OOŚ.*

---

### Pkt 10. Tabela emisji (Tabela 37) — sprzeczności pracy wentylacji szczytowej w nocy i brak podokresów przerw technologicznych (str. 160–184)

- **Lokalizacja w raporcie:**
  - **Str. 160–184 (Tabela nr 37):** Szczegółowe zestawienie emisji dla `E1–E84` (str. 160–178), `E85–E118` (str. 179–183), `E121` (pasza i agregat), `E123` (auta), `E163–E167` (pasza) (str. 183–184).
  - **Str. 184 (pod Tabelą 37):** *„Czas pracy emitorów dachowych (...) 7056 godzin (...) w okresach obliczeniowych nr 1, 3, 5, 7, 9, 11 i 13. Czas pracy emitorów szczytowych (...) **1008 godzin**. Wentylatory te będą pracowały **tylko w tych cyklach produkcyjnych które odbywać się będą latem przy najwyższych temperaturach w porze dnia**. W pliku obliczeniowym emisji (Operat FB) zostały ujęte w **okresach obliczeniowych nr 1**.”*
- **Analiza merytoryczna:**
  1. **Matematyczna i fizyczna sprzeczność pracy wentylatorów szczytowych w nocy:** Jeden cykl produkcyjny trwa dokładnie `42 dni × 24 h/dobę = 1 008 godzin`. Przypisanie wentylatorom szczytowym `1 008 godzin` pracy w **jednym okresie obliczeniowym nr 1** oznacza, że w modelu powietrza pracują one **nieprzerwanie przez 24 godziny na dobę — w tym przez CAŁĄ NOC**! Stoi to w bezpośredniej sprzeczności z deklaracją na tej samej str. 184 (*„w porze dnia”*) oraz z fundamentalnym założeniem rozdziału akustycznego (Rozdz. 11.2.3), gdzie przyjęto **0 godzin pracy wentylatorów szczytowych (89 dB) w porze nocy**! Z kolei gdyby pracowały wyłącznie w porze dnia (np. 10–12 h/dobę w upały), `1 008 h` musiałoby rozkładać się na 84–100 dni (co najmniej 2–3 cykle letnie), co całkowicie zmienia modelowane stężenia i częstości przekroczeń.
  2. **Jednoczesna emisja z nagrzewnic zimowych i wentylacji letniej:** W okresie nr 1 (lato, maksymalne chłodzenie wentylatorami szczytowymi) na emitorach dachowych `E1–E84` pozostawiono pełną emisję maksymalną ze spalania gazu w nagrzewnicach (`NO₂ = 0,01061 kg/h`, `CO = 0,00795 kg/h`).
  3. **Brak opisu parzystych podokresów (`2, 4, 6, 8, 10, 12, 14`) i zerowa emisja w przerwach technologicznych:** Z 14 podokresów (str. 188) w Tabeli 37 i opisie ze str. 184 ujęto jedynie cykle nieparzyste (`1, 3, 5, 7, 9, 11, 13`). Okresy parzyste (przerwy między cyklami) potraktowano jako zerową emisję — całkowicie pomijając w nich **wywóz obornika, mycie hal i dezynfekcję**.
  4. **Błędny nagłówek Tabeli 37:** Tytuł wskazuje na *„wariant inwestorski i alternatywny”*, podczas gdy wszystkie emitory szczytowe w Tabeli 37 mają wyłącznie parametry wariantu inwestorskiego (`h = 3 m`, brak `4B`).
- **Podstawa prawna:**
  - [Rozp. MŚ 2010/87](../../akty_prawne/06_rozp_wartosci_odniesienia_powietrze_DU_2010_87.md): **Załącznik nr 3** (spójność podokresów i czasu pracy źródeł).
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 1 i 6**.
  - [KPA](../../akty_prawne/10_kpa_DU_2025_1691.md): **art. 77 § 1, art. 80**.
- **Gotowa teza zarzutu:**
  > *Założenia czasu pracy emitorów szczytowych na str. 184 (1 008 godzin w jednym 42-dniowym okresie nr 1) oznaczają ich ciągłą, 24-godzinną pracę obejmującą pełną porę nocną, co wprost przeczy zarówno opisowi ze str. 184 („w porze dnia”), jak i założeniu 0 h pracy nocnej w modelu hałasu (Rozdz. 11.2.3). Model pomija ponadto emisje w parzystych podokresach przerw technologicznych (wywóz obornika i dezynfekcja).*

---

### Pkt 11. Dane meteorologiczne (Sulejów) — przemilczenie skrajnie niekorzystnej róży wiatrów (str. 185–187)

- **Lokalizacja w raporcie:**
  - **Str. 185–187 (Rozdz. 11.2.2.8, Tabele 38, 39, 40, Schemat 2):** Róża wiatrów ze stacji IMGW Sulejów (`20 458` obserwacji, anemometr `14 m`, `T = 280,4 K`). Udziały kierunków (Tabela 39): **SSE 15,21%**, **W 13,62%**, **SSW 10,46%**, **WSW 9,46%**, **WNW 8,42%**, **NNW 8,23%**. Prędkości wiatru (Tabela 40): `1 m/s` (**18,44%**), `2 m/s` (**19,00%**), `3 m/s` (**18,81%**).
- **Analiza merytoryczna:**
  1. **Brak informacji o okresie (latach) obserwacji meteorologicznych:** Nie podano, z jakich lat pochodzą dane ze stacji Sulejów (w standardowych bazach Operat FB są to często archiwalne szeregi z XX w., nieodzwierciedlające współczesnych fal upałów wymuszających znacznie dłuższą pracę wentylacji szczytowej).
  2. **Przemilczenie skrajnie niekorzystnego kierunku wiatrów względem zabudowy i OChK:** Własne dane z Tabeli 39 dowodzą, że **ponad 55% wiatrów w roku** wieje z sektora południowego i zachodniego (`SSE + S + SSW + WSW + W = 55,01%`). Oznacza to, że smuga amoniaku, siarkowodoru, pyłów i odorów jest przez ponad połowę roku znoszona **bezpośrednio na północ i wschód** — czyli dokładnie w stronę **zabudowy mieszkaniowej wsi Modrzewek** (gdzie zasięg odorów bez fikcyjnej redukcji sięga 739 m na N i 380 m na E) oraz w stronę **Obszaru Chronionego Krajobrazu Doliny Wolbórki** (20 m od granicy inwestycji)!
  3. **Dominacja wiatrów słabych:** Aż **56,25% czasu w roku** (Tabela 40) stanowią wiatry słabe (`1–3 m/s`), które w stanach równowagi stałej i inwersyjnej (stany 5 i 6 w Tabeli 38) powodują **najgorsze rozpraszanie smugi i maksymalną koncentrację odorów i NH₃ na wysokości oddychania ludzi**. Raport nie zawiera żadnej analizy tej zależności.
- **Podstawa prawna:**
  - [Rozp. MŚ 2010/87](../../akty_prawne/06_rozp_wartosci_odniesienia_powietrze_DU_2010_87.md): **Załącznik nr 3**.
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 6–8**.
- **Gotowa teza zarzutu:**
  > *Raport pomija kluczowy wniosek wynikający z własnych danych meteorologicznych (Tabele 39–40, str. 187): ponad 55% wiatrów w roku wieje z sektora S–W, znosząc zanieczyszczenia i odory bezpośrednio na zabudowę mieszkaniową wsi Modrzewek oraz sąsiadujący w odległości 20 m OChK Doliny Wolbórki, przy aż 56,25% udziale wiatrów słabych (1–3 m/s) sprzyjających kumulacji zanieczyszczeń przy gruncie.*

---

### Pkt 12. Wysokie tło PM10/PM2,5, brak tła BaP oraz całkowity brak oceny depozycji NH₃ (37,7 Mg/rok) i pyłów na OChK Doliny Wolbórki (str. 188)

- **Lokalizacja w raporcie:**
  - **Str. 188 (Tabela nr 41 — Wartości tła powietrza):** `PM10`: `Da = 40`, `R = 20` (**50% normy**), `Da-R = 20 µg/m³`; `PM2,5`: `Da = 20`, `R = 12` (**60% normy**), `Da-R = 8 µg/m³`; `NH₃`: `Da = 50`, `R = 5`, `Da-R = 45 µg/m³`; `H₂S`: `Da = 5`, `R = 0,5`, `Da-R = 4,5 µg/m³`. Brak tła **benzo(a)pirenu**. Brak numeru i daty pisma GIOŚ.
- **Analiza merytoryczna:**
  1. **Wysokie tło pyłów drobnych i pominięcie przekroczonego tła BaP:** Już przed powstaniem fermy tło zajmuje **50% normy rocznej PM10** i **60% normy rocznej PM2,5** (zostaje tylko `8 µg/m³` marginesu, z czego sama ferma — nawet przy zaniżonym modelu! — zużywa `2,913 µg/m³`, tj. **36,4% marginesu**, doprowadzając stężenie do `14,91 µg/m³` = **74,6% normy**). Jednocześnie w Tabeli 41 **całkowicie przemilczano tło benzo(a)pirenu**, które w strefie łódzkiej od lat przekracza poziom docelowy (`1 ng/m³`) 2- do 4-krotnie! Brak też sygnatury i daty pisma GIOŚ oraz numerów CAS dla NH₃ i H₂S.
  2. **KRYTYCZNY BRAK OCENY DEPOZYCJI AMONIAKU (37,7 Mg/rok) I PYŁÓW (32,4 Mg/rok) NA OChK DOLINY WOLBÓRKI (20 m):**
     - W odległości zaledwie **20 m** od inwestycji rozciąga się **Obszar Chroniony Krajobrazu Doliny Wolbórki** (Uchwała Nr XXXI/613/12 Sejmiku Woj. Łódzkiego).
     - Wartości odniesienia z Rozp. MŚ 2010/87 (`Da = 50 µg/m³` dla NH₃) służą wyłącznie ochronie zdrowia ludzi, **nie zaś ochronie ekosystemów**. Według wytycznych naukowych Konwencji LRTAP (UNECE) **poziom krytyczny amoniaku (NH₃) dla ochrony roślinności** wynosi zaledwie **`1 µg/m³`** (dla porostów i mszaków) oraz **`3 µg/m³`** (dla roślin naczyniowych i lasów).
     - Tymczasem wyliczone w Tabeli 44 (str. 192) stężenie średnioroczne NH₃ z samej fermy sięga **`Sa = 18,28 µg/m³`** (a z tłem **`23,28 µg/m³`**) — co oznacza **6- do 23-krotne przekroczenie poziomu krytycznego dla roślinności!** Emisja **`37,7 Mg NH₃/rok`** (`~31 Mg czystego azotu/rok`) oraz **`32,4 Mg pyłu/rok`** (opad do `58,2 g/m²/rok`) będzie powodować silną **eutrofizację i zakwaszenie gleb, lasów i wód** w OChK Doliny Wolbórki oraz w zlewni będącej w złym stanie JCWP Moszczanka Właściwa. Raport **w ogóle tego nie ocenia**!
- **Podstawa prawna:**
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 2, 2a i 6** (ocena oddziaływania na formy ochrony przyrody i różnorodność biologiczną).
  - [Prawo ochrony środowiska](../../akty_prawne/11_prawo_ochrony_srodowiska_DU_2026_1453.md): **art. 6** (zasada prewencji i przezorności), **art. 144**.
  - [Uchwała OChK Doliny Wolbórki Nr XXXI/613/12](../../akty_prawne/14_ochk_doliny_wolborki_uchwala_XXXI_613_12.md): **§ 2–3**.
- **Gotowa teza zarzutu:**
  > *Raport całkowicie pomija ocenę depozycji azotu (37,7 Mg NH₃/rok) i opadu pyłów (32,4 Mg/rok) na położony zaledwie 20 m od inwestycji Obszar Chronionego Krajobrazu Doliny Wolbórki, mimo że obliczone stężenie średnioroczne NH₃ (18,28 µg/m³, z tłem 23,28 µg/m³) 6–23-krotnie przekracza poziom krytyczny amoniaku dla roślinności (1–3 µg/m³). Ponadto Tabela 41 pomija przekroczone w woj. łódzkim tło benzo(a)pirenu, przy już wysokim tle PM10 (50% normy) i PM2,5 (60% normy).*

---

### Pkt 13. Rażące błędy w tabelach wyników modelowania (Tabele 42–46) — pomylenie `0,1*D1` z `0,1*Da`, zniknięcie BaP i uchylone rozporządzenie (str. 189–193)

- **Lokalizacja w raporcie:**
  - **Str. 190 (Tabela 42):** `116 emitorów`; w *Zakresie pełnym* wymieniono: `amoniak, siarkowodór, pył PM-10, SO₂, NO₂, benzo/a/piren`.
  - **Str. 190–191 (Tabela 43 — „spełnienie warunku 0,1\*D1”):** W kolumnie `0.1*D1(ug/m3)` wpisano: `PM10 = 4,0`, `SO₂ = 2,0`, `NO₂ = 4,0`, `CO = -`, `amoniak = 5,0`, `siarkowodór = 0,5`, `węglowodory arom. = 4,3`, `węglowodory alif. = 100,0`, `PM2,5 = 2,0`. Brak `benzo(a)pirenu`.
  - **Str. 192 (Tabela 44 — `Da-R` i Tabela 45 — częstość przekroczeń):** Brak `benzo(a)pirenu`; kolumna częstości przekroczeń w Tabeli 45 opisana błędnie jako `D1 [ug/m3]` z samymi zerami (w tym dla `PM2,5`).
  - **Str. 193 (Opad pyłu, Standardy emisyjne, Tabela 46):** Ucięty wzór `Rp = 10% *`; powołanie *„rozporządzenia Ministra Środowiska z dnia 1 marca 2018 r. w sprawie standardów emisyjnych”*; w Tabeli 46 brak CH₄, N₂O i CO₂.
- **Analiza merytoryczna:**
  1. **Kompromitujący błąd metodyczny w Tabeli 43 (`0,1*D1` vs `0,1*Da`):** Zgodnie z **Załącznikiem nr 3 pkt 3.1 (wzór 3.2)** Rozp. MŚ 2010/87, w zakresie skróconym sprawdza się warunek `Σ Smm ≤ 0,1 × D1` (10% wartości **1-godzinnej**!). Tymczasem autor w kolumnie zatytułowanej `0.1*D1(ug/m3)` wpisał wartości **`0,1 × Da`** (10% wartości **rocznej**!): dla PM10 wpisał `4,0` zamiast `28,0`, dla SO₂ `2,0` zamiast `35,0`, dla NO₂ `4,0` zamiast `20,0`, dla NH₃ `5,0` zamiast `40,0`, dla H₂S `0,5` zamiast `2,0`, dla węglowodorów aromatycznych `4,3` zamiast `100,0`, a dla CO wpisał `-` (choć `0,1 × D1 = 3 000 µg/m³`!). Dowodzi to elementarnego niezrozumienia metodyki referencyjnej.
  2. **Całkowite zniknięcie benzo(a)pirenu z wyników:** Mimo że w Tabeli 42 (str. 190) `benzo/a/piren` został zakwalifikowany do **zakresu pełnego obliczeń**, w Tabelach 43, 44 i 45 **całkowicie go pominięto** (w tym nie sprawdzono warunku `Sa ≤ Da - R` przy przekroczonym w województwie tle BaP!).
  3. **Brak wyników dla wariantu alternatywnego i skumulowanego:** W całym rozdziale 11.2.2.10 przedstawiono wyniki wyłącznie dla wariantu inwestorskiego **bez kumulacji** — brak jakichkolwiek tabel `Smm`, `Sa`, `S99,8` i opadu pyłu dla wariantu alternatywnego i dla oddziaływań skumulowanych. Brak też podania wartości `S99,8` i współrzędnych punktów maksymalnych oraz brak weryfikacji stężeń dla budynków wyższych niż parterowe w odległości `< 10 × h` (Zał. nr 3 pkt 3.2 Rozp. MŚ 2010/87).
  4. **Powołanie uchylonego rozporządzenia i błędy redakcyjne (str. 193):** Rozporządzenie MŚ z dnia 1 marca 2018 r. ws. standardów emisyjnych **nie obowiązuje** (zostało zastąpione przez **Rozporządzenie Ministra Klimatu z dnia 24 września 2020 r.**, Dz.U. 2020 poz. 1860). Dodatkowo w Tabeli 45 nagłówek `D1 [ug/m3]` wklejono błędnie zamiast `Częstość przekroczeń [%]` (i wpisano `0` dla PM2,5, które nie ma normy `D1`), a na str. 193 ucięto wzór `Rp = 10% *`.
- **Podstawa prawna:**
  - [Rozp. MŚ 2010/87](../../akty_prawne/06_rozp_wartosci_odniesienia_powietrze_DU_2010_87.md): **§ 4–5**, **Załącznik nr 3 pkt 3.1–3.2**.
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 6–8**.
  - [KPA](../../akty_prawne/10_kpa_DU_2025_1691.md): **art. 77 § 1, art. 80**.
- **Gotowa teza zarzutu:**
  > *Wyniki modelowania w Tabelach 42–46 (str. 190–193) są wadliwe i niewiarygodne: w Tabeli 43 w kolumnie `0,1*D1` wpisano błędnie wartości `0,1*Da` (pomylenie stężeń 1-godzinnych z rocznymi), benzo(a)piren zakwalifikowany w Tabeli 42 do pełnego zakresu całkowicie zniknął z Tabel 43–45, brak jakichkolwiek tabel wyników dla wariantu alternatywnego i skumulowanego, a na str. 193 powołano uchylone rozporządzenie z 1 marca 2018 r.*

---

### Pkt 14. Stanowiska pomiarowe (sprzeczność i brak stałych lokalizacji) oraz pusta strona 195 (str. 194–195)

- **Lokalizacja w raporcie:**
  - **Str. 194:** Najpierw: *„ulokowanie stanowisk pomiarowych na każdym z 6 budynków na pierwszych emitorach **dachowych i szczytowych**”* (wzmianka o `Ryc. 1` ze stanowiskami `Sp1–Sp12`, przy czym brak samej ryciny w tekście). Następnie: *„Inwestor **nie będzie podawał dokładnych współrzędnych** (...) Proponuje się wykonywanie pomiarów przy użyciu **przenośnych stanowisk** do pomiaru. Proponowane emitory wyznaczone do pomiarów stanowią **wentylatory dachowe** znajdujące się na budynku nr 1, 2, 3, 4, 5 i 6.”*
  - **Str. 195:** **Całkowicie pusta strona** (wyłącznie numer `195`).
- **Analiza merytoryczna:**
  1. **Wewnętrzna sprzeczność (Marszałek pkt 1):** Jak wytknął Marszałek na str. 3 opinii, tekst na str. 194 jest sam ze sobą sprzeczny — raz obejmuje stanowiskami emitory dachowe i szczytowe (`Sp1–Sp12`), a kilka linijek niżej ogranicza je wyłącznie do wentylatorów dachowych.
  2. **Ryzyko odmowy pozwolenia zintegrowanego (art. 221 ust. 2 pkt 2 i art. 147 ust. 4 POŚ):** Marszałek (str. 2–3 i 9 opinii) kategorycznie wskazał, że stanowisko pomiarowe to nie tylko króciec, ale również **bezpieczny dostęp do zainstalowania aparatury pomiarowej** (dla prowadzącego i dla WIOŚ) dla **każdego układu pracy wentylacji** (dachowej i szczytowej), co musi zostać przewidziane **już na etapie DŚU i projektu budowlanego**, pod rygorem **odmowy wydania pozwolenia zintegrowanego**. Odmowa podania lokalizacji przez inwestora na str. 194 jest więc niedopuszczalna.
  3. **Pusta strona 195:** Świadczy o niekompletności lub błędnym złożeniu wersji ujednoliconej raportu (prawdopodobnie brakująca grafika `Ryc. 1`).
- **Podstawa prawna:**
  - [Prawo ochrony środowiska](../../akty_prawne/11_prawo_ochrony_srodowiska_DU_2026_1453.md): **art. 147 ust. 4**, **art. 208 ust. 1**, **art. 221 ust. 2 pkt 2**.
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 82 ust. 1 pkt 1 lit. c**.
  - [Opinia Marszałka Woj. Łódzkiego](../../raport_oos_przetworzone/02_opinie_i_uzgodnienia/opinia_marszalek.md): **str. 2–3, 9 oraz pkt 1 (str. 3)**.
- **Gotowa teza zarzutu:**
  > *Zapisy dotyczące stanowisk pomiarowych na str. 194 są wewnętrznie sprzeczne (pomijają wentylatory szczytowe — pkt 1 opinii Marszałka) i naruszają art. 221 ust. 2 pkt 2 w zw. z art. 147 ust. 4 POŚ poprzez odmowę wskazania ich lokalizacji oraz próbę zastąpienia ich bliżej nieokreślonymi „przenośnymi stanowiskami”, co jak wskazał Marszałek grozi odmową wydania pozwolenia zintegrowanego.*

---

### Pkt 15. Oddziaływanie złowonne — bezprawna wymówka „braku ustawy odorowej”, brak BAT 12 i błędy w progach wyczuwalności (str. 196–197)

- **Lokalizacja w raporcie:**
  - **Str. 196 (Rozdz. 11.2.2.11):** *„nie można jednoznacznej ocenić stopnia ogólnej uciążliwości zapachowej instalacji wobec braku sparametryzowanych kryteriów tej oceny (brak uregulowań prawnych)”* — mimo przyznania trzy zdania wcześniej, że zapach z ok. 200 związków *„odbierany jest w negatywnym odczuciu i przy dłuższym kontakcie staje się uciążliwy”*.
  - **Str. 197:** Progi wyczuwalności węchowej: `amoniak = 50 µg/m³`, `skatol = 100 µg/m³`, `p-krezol = 600 µg/m³`, `kwas propionowy = 50 µg/m³`, `kwas n-masłowy = 1 µg/m³`, `siarkowodór = 0,200 ppm czyli około 0,3042 mg/m³` (`304,2 µg/m³`).
- **Analiza merytoryczna:**
  1. **Bezprawne zasłanianie się „brakiem uregulowań prawnych”:** Dla instalacji IPPC (>40 000 stanowisk drobiu) obowiązują bezpośrednio wiążące **Konkluzje BAT (Decyzja UE 2017/302)**, w tym **BAT 12 (Plan zarządzania zapachami)** i **BAT 13 (Kombinacja technik zapobiegania i ograniczania emisji zapachów)**, a także **art. 6 POŚ** (zasada przezorności i prewencji) oraz **art. 144 POŚ**. Zgodnie z BAT 12 plan zarządzania zapachami jest **obligatoryjny** zawsze, gdy oczekuje się, że obiekty wrażliwe odczują dokuczliwość zapachu — raport nie przedstawia takiego planu! Również utrwalone orzecznictwo NSA (m.in. II OSK 1969/18, III OSK 4512/21) nakazuje organowi OOŚ pełną ocenę uciążliwości odorowej wpływającej na warunki życia ludzi.
  2. **Rażące błędy w progach wyczuwalności węchowej (zawyżenie o 2–5 rzędów wielkości!):** Podany na str. 197 próg wyczuwalności **siarkowodoru** (`0,200 ppm = 304,2 µg/m³`) jest zawyżony **50–400-krotnie** względem rzeczywistego progu węchowego człowieka (`0,0005–0,0047 ppm`, tj. `0,7–7 µg/m³` — wartość `304 µg/m³` przekracza nawet normę 1-godzinną `D1 = 20 µg/m³` ponad 15-krotnie!). Analogicznie zawyżono progi dla **p-krezolu** (`600 µg/m³` zamiast ok. `0,05–1 µg/m³`) oraz **skatolu** (`100 µg/m³` zamiast ok. `0,0005–0,01 µg/m³`). Nawet dla samego **amoniaku** własny próg autora (`50 µg/m³`) jest przekroczony ponad 2,5-krotnie (`Smm = 126,7 µg/m³` w Tab. 43)!
  3. **Brak danych liczbowych w treści raportu:** W całym rozdziale 11.2.2.11 nie zamieszczono ani jednej tabeli z wynikami stężeń odorowych w punktach receptorowych (zabudowie mieszkaniowej), odsyłając wyłącznie do zewnętrznych załączników.
- **Podstawa prawna:**
  - [Konkluzje BAT IRPP (Decyzja UE 2017/302)](../../akty_prawne/03_konkluzje_bat_irpp_2017_302.md): **BAT 12** (obligatoryjny plan zarządzania zapachami), **BAT 13**.
  - [Prawo ochrony środowiska](../../akty_prawne/11_prawo_ochrony_srodowiska_DU_2026_1453.md): **art. 6**, **art. 144**, **art. 204 ust. 1**.
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 6–8 i ust. 5**.
- **Gotowa teza zarzutu:**
  > *Powoływanie się na str. 196 na „brak uregulowań prawnych” w celu uchylenia się od oceny uciążliwości zapachowej narusza art. 6 i art. 144 POŚ oraz wiążące dla instalacji IPPC konkluzje BAT 12 i BAT 13 (Decyzja UE 2017/302). Raport nie zawiera obowiązkowego Planu Zarządzania Zapachami (BAT 12), a w części opisowej (str. 197) podaje rażąco zawyżone (o 2–5 rzędów wielkości) progi wyczuwalności węchowej H₂S, p-krezolu i skatolu.*

---

### Pkt 16. Nieudowodniona 65% redukcja odorów (BIOSAN KZ 2000), przekroczenia mimo redukcji i pozorne „pasy zieleni” (str. 198–199)

- **Lokalizacja w raporcie:**
  - **Str. 198:** Wskaźnik emisji odorowej: *„Kurczęta brojlery głęboka ściółka - wskaźniki emisji odorowej: **0,12 ou/zwierzę/1kg**”*. Następnie: *„dokumentacja producenta preparatów biologicznych (...) skuteczność redukcji emisji i odorów – nawet do 90% (...) zwiększenie dawek preparatu w chlewni i redukcji emisji substancji do **65%** w tych obiektach chowu i jednocześnie zmniejszenie dawek na planowanych kurnikach także do **65%**”*. Pasy zieleni: `2–4 m` szerokości, 2–3-letnie sadzonki cisów (wolnorosnących) i świerków.
  - **Str. 199 (Wnioski):** *„dla wariantu Inwestorskiego, na obszarach zamieszkałych częstość przekroczeń odorów (ou) wyniosła około 0,6 (mniej niż 1,2); dla wariantu Alternatywnego około 1,2 (...) Przedsięwzięcie nie będzie powodować przekroczeń **standardów emisyjnych** emitowanych substancji w powietrzu atmosferycznym (wartości odniesienia).”*
- **Analiza merytoryczna:**
  1. **Fikcyjna, nieudowodniona 65% redukcja odorów preparatem do szamb (BIOSAN KZ 2000) — kluczowy zarzut Marszałka (str. 3, 5, 9, pkt 11):**
     - Przyjęta 65% redukcja odorów opiera się wyłącznie na materiałach marketingowych producenta preparatu biologicznego (typu **BIOSAN KZ 2000**, przeznaczonego do **szamb i płynnej gnojowicy**, a nie do suchej ściółki w halach brojlerowych!).
     - **Marszałek Województwa Łódzkiego (pkt 11 opinii)** wprost zakwestionował to założenie: *„przedstawione dokumenty **nie wskazują jednoznacznie na przyjętą skuteczność redukcji emisji odorów** przez preparaty przeznaczone do takiego zastosowania”*.
     - Konkluzje BAT (BAT 13 i BAT 32) **nie uznają** posypywania ściółki probiotykami za technikę o potwierdzonej 65% redukcji emisji odorów. Jedyne techniki o potwierdzonej wysokiej redukcji (40–80%) to **systemy oczyszczania powietrza (płuczki / biofiltry — BAT 13 lit. e, BAT 32 lit. f)**, z których inwestor wprost **zrezygnował w opisie BAT 28** (sprzeczność wytknięta przez Marszałka w pkt 3!).
  2. **PRZEKROCZENIA WYKAZANE NAWET PRZY FIKCYJNEJ REDUKCJI 65% I BEZ KUMULACJI:**
     - Marszałek (str. 3, 5 i 9 opinii) jednoznacznie stwierdził, że **nawet przy zakładanym, nieudowodnionym poziomie redukcji 65% i nawet bez uwzględniania kumulacji**, dokumentacja inwestora **wykazuje przekroczenia zakładanych kryteriów uciążliwości zapachowych w odniesieniu do obiektów wrażliwych**!
     - W wariancie realnym (bez fikcyjnej redukcji 65%) ponadnormatywna uciążliwość odorowa (>3% czasu w roku) sięga **739 m na północ, 380 m na wschód oraz 280 m na południe i zachód**, obejmując **co najmniej 11 działek zabudowy mieszkaniowej** (m.in. dz. 246/2, 249, 223/3, 223/2, 209, 208/2, 213/2, 213/5, 206/1, 204).
  3. **Zaniżenie emisji odorowej jeszcze przed redukcją (Marszałek pkt 7):** Wskaźnik `0,12 ou/zwierzę/1kg` pozbawiony jest jednostki czasu (`/s`), a ponadto w obliczeniach (Zał. 20a) przyjęto zaniżoną średnią masę brojlerów **`1,37547619 kg`** (i max `2,65 kg`), podczas gdy na str. 49 raportu średnia masa wynosi **`2,6 kg`** (a końcowa `2,8–3,0 kg`) — co **prawie dwukrotnie zaniża wyjściową emisję odorów**!
  4. **Pozorne „pasy zieleni” i błędy we wnioskach (str. 198–199):** Pas szerokości `2–4 m` obsadzony 2–3-letnimi sadzonkami (30–60 cm wysokości) i wolnorosnącymi cisami nie stanowi żadnej bariery dla smugi gazów wyrzucanych na wysokości `6,9 m` z prędkością `14,16 m/s` (efektywna wysokość smugi `>10–15 m`). Na str. 199 podano wyrwane z kontekstu liczby bez jednostek (`0,6`, `1,2`) i **pomylono pojęcia prawne** (*„standardy emisyjne”* z *„wartościami odniesienia”*).
- **Podstawa prawna:**
  - [Prawo ochrony środowiska](../../akty_prawne/11_prawo_ochrony_srodowiska_DU_2026_1453.md): **art. 6** (zasada przezorności), **art. 144**, **art. 204 ust. 1**.
  - [Konkluzje BAT IRPP (Decyzja UE 2017/302)](../../akty_prawne/03_konkluzje_bat_irpp_2017_302.md): **BAT 2, BAT 12, BAT 13, BAT 28, BAT 32**.
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 6–8 i ust. 5**.
  - [Opinia Marszałka Woj. Łódzkiego](../../raport_oos_przetworzone/02_opinie_i_uzgodnienia/opinia_marszalek.md): **str. 3, 5, 9 oraz pkt 2, 3, 7, 11**.
- **Gotowa teza zarzutu:**
  > *Założona na str. 198–199 redukcja emisji odorów o 65% za pomocą preparatu biologicznego (typu BIOSAN KZ 2000 do szamb/gnojowicy) nie jest udowodniona naukowo ani uznana w Konkluzjach BAT (BAT 13, BAT 32), co jednoznacznie zakwestionował Marszałek Województwa Łódzkiego (pkt 11 opinii). Co kluczowe, nawet przy przyjęciu tej fikcyjnej redukcji i zaniżonej masy brojlerów (`1,375 kg` zamiast `2,6–3,0 kg`) — oraz bez kumulacji — wykazano przekroczenia kryteriów odorowych na obiektach wrażliwych, co w świetle art. 6 i 144 POŚ oraz BAT 12–13 dyskwalifikuje przedsięwzięcie w proponowanym kształcie.*

---

### Pkt 17. Rażąco niekompletna i sfałszowana analiza skumulowana powietrza i odorów (str. 198–199)

- **Lokalizacja w raporcie:**
  - **Str. 198:** *„Należy zauważyć, że główne odory będą emitowane z **chlewni, która jest w trakcie realizacji** (...) Inwestor jest w trakcie realizacji przedsięwzięcia określonego decyzją o środowiskowych uwarunkowaniach Burmistrza Wolborza znak: RB.6220.6.19.2017 z dnia 17 maja 2018 r.”*
  - **Powiązanie z Tabelą 35/37 (luka `E124–E162`) oraz [Opinią Marszałka (pkt 11–18, str. 5–6)](../../raport_oos_przetworzone/02_opinie_i_uzgodnienia/opinia_marszalek.md).**
- **Analiza merytoryczna:**
  Analiza oddziaływań skumulowanych na jakość powietrza i odory jest **całkowicie niewiarygodna** z sześciu niezależnych powodów (potwierdzonych w całości przez Marszałka w pkt 11–18 opinii):
  1. **Pominięcie chlewni inwestora na działce nr ewid. 130 obręb Modrzewek (Marszałek str. 3, 5, pkt 18):** Mimo że działka 130 należy do inwestora i w piśmie z 10.02.2026 r. deklarował on uwzględnienie jej w kumulacji, **nie ujęto jej ani w obliczeniach powietrza, ani odorów**!
  2. **Całkowite pominięcie emisji pyłu z 39 emitorów chlewni `E124–E162` (Marszałek pkt 13):** W analizie skumulowanej dla emitorów `E124–E162` nie uwzględniono emisji pyłu ogółem, PM10 i PM2,5 — bez jakiegokolwiek uzasadnienia (przy już zajętych 50–60% normy przez tło!).
  3. **Absurdalne założenie `0 ou/szt.` dla 1 140 prosiąt w porodówce (Marszałek pkt 12):** Przyjęcie zerowej emisji odorowej dla 1 140 prosiąt przebywających w budynku porodówki jest sprzeczne z elementarną wiedzą zootechniczną i zaniża skumulowane odory.
  4. **Pominięcie emisji odorów z płyty obornikowej oraz zbiorników na gnojowicę i gnojówkę (Marszałek pkt 17):** Mimo że dla tych obiektów wyliczono w załączniku nr 15 emisję NH₃ i H₂S, całkowicie pominięto je w modelowaniu odorów.
  5. **Rozbieżności dotyczące chlewni na dz. 214 i fałszywy status *„w trakcie realizacji”* (Marszałek pkt 11, 14–16):** W Zał. 20a chlewnia ma **12 budynków**, podczas gdy w DŚU z 17.05.2018 r. mowa jest o **3 budynkach**; niezgodne są obsady, kategorie zwierząt i parametry emitorów chlewni nr 3 oraz odchowalni/knurów. Ponadto deklaracja ze str. 198, że chlewnia *„jest w trakcie realizacji”*, jest nieprawdziwa (wniosek o pozwolenie na budowę `GBR.6740.810.2019.JA` pozostał bez rozpatrzenia, a DŚU z 2018 r. wygasła).
  6. **Pominięcie innych pobliskich ferm wielkotowarowych:** W analizie skumulowanej pominięto sąsiednie instalacje: fermę w **Stanisławowie** (dec. `479/2020`, `13 940 m³`) oraz kurnik w **Modrzewku** (dec. `451/2023`, dz. `191/9, 198/3`).
- **Podstawa prawna:**
  - [Ustawa OOŚ](../../akty_prawne/01_ustawa_oos_DU_2026_670.md): **art. 66 ust. 1 pkt 3b, pkt 6–8** (obligatoryjna ocena oddziaływań skumulowanych z istniejącymi i planowanymi przedsięwzięciami).
  - [KPA](../../akty_prawne/10_kpa_DU_2025_1691.md): **art. 7, art. 77 § 1, art. 80**.
  - [Opinia Marszałka Woj. Łódzkiego](../../raport_oos_przetworzone/02_opinie_i_uzgodnienia/opinia_marszalek.md): **pkt 11–18 (str. 5–6)**.
- **Gotowa teza zarzutu:**
  > *Analiza oddziaływań skumulowanych na jakość powietrza i odory (str. 198–199 oraz załączniki) narusza art. 66 ust. 1 pkt 3b ustawy OOŚ i art. 77 § 1 KPA. Jak potwierdził Marszałek Województwa Łódzkiego (pkt 11–18 opinii), pominięto w niej chlewnię inwestora na dz. 130, emisję pyłów z 39 emitorów chlewni (`E124–E162`), odory z płyty obornikowej i zbiorników gnojowicy, przyjęto absurdalną emisję `0 ou/szt.` dla 1 140 prosiąt, a ponadto pominięto sąsiednie fermy w Stanisławowie i Modrzewku (dz. 191/9, 198/3).*

---

## 3. Podsumowanie audytu i rekomendacja procesowa

Audyt wszystkich 55 stron Części 05 raportu głównego OOŚ (**Rozdz. 11.2.2, str. 145–199**) wykazał **17 udokumentowanych grup uchybień** (w tym **11 o wadze KRYTYCZNEJ** i **6 o wadze WYSOKIEJ**). Skumulowany efekt błędów (zawyżenie szorstkości `z0 = 0,5`, zawyżenie prędkości wylotowych, 6–7-krotne zaniżenie transportu, 13–15-krotne zaniżenie emisji NOx i pyłu z agregatu, pominięcie przeładunku obornika, nieuprawnione `0,08 kg NH₃` przy masie 3 kg, nieudowodniona 65% redukcja odorów preparatem do szamb, zaniżona masa brojlerów `1,375 kg`, pominięcie chlewni dz. 130 i pyłów `E124–E162`, `0 ou/szt.` dla 1 140 prosiąt oraz brak oceny depozycji na OChK Doliny Wolbórki) sprawia, że **przedstawione w raporcie modelowanie jakości powietrza i odorów jest merytorycznie i prawnie zdyskwalifikowane**.

**Rekomendacja:** Wnieść w trybie art. 33 ustawy OOŚ (a w razie wydania decyzji — w odwołaniu do SKO) o **odmowę wydania decyzji o środowiskowych uwarunkowaniach** z uwagi na niespełnienie wymogów art. 66 ust. 1 pkt 1, 2, 3b, 5–8 i ust. 5 OOŚ, art. 6, 144 i 204 ust. 1 POŚ, Rozp. MŚ 2010/87 oraz Konkluzji BAT 12, 13 i 32 (Decyzja UE 2017/302), wskazując na bezpośrednie potwierdzenie kluczowych zarzutów w [Opinii Marszałka Województwa Łódzkiego z 25.11.2026 r.](../../raport_oos_przetworzone/02_opinie_i_uzgodnienia/opinia_marszalek.md).
