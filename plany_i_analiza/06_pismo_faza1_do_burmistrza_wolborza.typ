// ─── Dane do uzupełnienia ──────────────────────────────────
// Adres do doręczeń elektronicznych (e-Doręczenia), format AE:PL-XXXXX-XXXXX-XXXXX-XX.
// Dopóki jest none, w piśmie widać czerwone pole do uzupełnienia.
#let ade = "AE:PL-21613-13734-TUJIJ-28"
// Data pisma, np. "15 grudnia 2026 r."; none = puste miejsce do wpisania ręcznie.
#let data-pisma = "11 grudnia 2026 r."

#set document(
  title: "Pismo w sprawie ZOS.6220.10.2025.MJ – Burmistrz Wolborza",
  author: "Paweł Sierszeń",
)

#let ink = rgb("#111827")
#let muted = rgb("#4b5563")
#let navy = rgb("#1e3a5f")
#let rule = rgb("#d1d5db")

#let ade-text = if ade == none {
  box(fill: rgb("#fee2e2"), outset: (y: 2pt), inset: (x: 3pt))[#text(fill: rgb("#b91c1c"), weight: "bold")[AE:PL-#h(2.4cm) (uzupełnić)]]
} else { ade }

#set page(
  paper: "a4",
  margin: (top: 2.0cm, bottom: 2.0cm, left: 2.3cm, right: 2.0cm),
  footer: context {
    set text(size: 8pt, fill: muted)
    [ZOS.6220.10.2025.MJ · Paweł Sierszeń]
    h(1fr)
    [Strona #counter(page).display() z #counter(page).final().first()]
  },
)

#set text(font: ("Helvetica Neue", "Arial"), size: 10pt, lang: "pl", fill: ink)
#set par(justify: true, leading: 0.62em, spacing: 0.9em)
#set list(indent: 4pt, body-indent: 6pt, spacing: 0.6em)
#set enum(indent: 4pt, body-indent: 6pt, spacing: 0.7em)

#show heading.where(level: 2): it => block(breakable: false, above: 14pt, below: 6pt)[
  #set par(justify: false)
  #text(size: 10.5pt, weight: "bold", fill: navy, it.body)
]
#show heading.where(level: 3): it => block(breakable: false, above: 12pt, below: 5pt)[
  #set par(justify: false)
  #text(size: 10pt, weight: "bold", it.body)
]

// ─── Data i miejscowość ────────────────────────────────────
#align(right)[
  Modrzewek, #if data-pisma == none [dnia #box(width: 1.2cm, stroke: (bottom: 0.5pt + muted)) grudnia 2026 r.] else [#data-pisma]
]

#v(8pt)

// ─── Nadawca i adresat ─────────────────────────────────────
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.2cm,
  [
    #set par(justify: false)
    #text(size: 8pt, fill: muted, weight: "medium")[NADAWCA] \
    *Paweł Sierszeń* \
    Modrzewek 53a, 97-320 Wolbórz \
    tel. +48 607 947 496 \
    #text(size: 9pt)[adres do doręczeń elektronicznych:] \
    #ade-text
  ],
  [
    #set par(justify: false)
    #text(size: 8pt, fill: muted, weight: "medium")[ADRESAT] \
    *Burmistrz Wolborza* \
    Urząd Miejski w Wolborzu \
    pl. Jagiełły 28, 97-320 Wolbórz \
    #text(fill: muted)[Referat Ochrony Środowiska]
  ],
)

#v(10pt)

#block(width: 100%, stroke: (left: 2pt + navy), inset: (left: 9pt, y: 3pt))[
  #set par(justify: false)
  *Znak sprawy: ZOS.6220.10.2025.MJ* \
  Postępowanie w sprawie wydania decyzji o środowiskowych uwarunkowaniach dla budowy 6 kurników (471 000 szt. brojlerów w cyklu, 1 884 DJP) na dz. nr 215 i 216/2, obręb 0023 Modrzewek
]

#v(10pt)

#align(center)[
  #set par(justify: false)
  #text(size: 12pt, weight: "bold", fill: navy)[
    Uwagi dotyczące przeszkód w wydaniu decyzji \ oraz wniosek o udostępnienie informacji
  ]
]

#v(6pt)

Szanowny Panie Burmistrzu,

w piśmie z 10 grudnia 2026 r. (znak: ZOS.604.5.2026.MJ) Urząd poinformował, że obwieszczenie z art. 33 ust. 1 ustawy z dnia 3 października 2008 r. o udostępnianiu informacji o środowisku i jego ochronie, udziale społeczeństwa w ochronie środowiska oraz o ocenach oddziaływania na środowisko (t.j. Dz.U. 2026 poz. 670, dalej: _ustawa OOŚ_) zostanie opublikowane po zgromadzeniu pełnego materiału dowodowego. Postępowanie dowodowe nadal trwa.

Jako mieszkaniec Modrzewka wskazuję poniżej siedem okoliczności wynikających z akt sprawy i rejestrów publicznych. Moim zdaniem nie da się ich usunąć poprawkami redakcyjnymi raportu. Wydanie decyzji bez ich wyjaśnienia naruszałoby art. 7, art. 77 § 1 i art. 80 ustawy z dnia 14 czerwca 1960 r. – Kodeks postępowania administracyjnego (t.j. Dz.U. 2025 poz. 1691, dalej: _KPA_) oraz art. 80–81 ustawy OOŚ.

== 1. Opinia Marszałka Województwa Łódzkiego – 23 nierozstrzygnięte zastrzeżenia

Opinia Marszałka z 25 listopada 2026 r. (znak: KLSIV.7220.57.2025.KM) wpłynęła 26 listopada 2026 r., już po wydaniu uzgodnień i opinii RZGW, RDOŚ i PPIS. Organy te nie mogły się więc do niej odnieść. Opinia zawiera 23 zastrzeżenia, m.in.:
- pominięcie konkluzji *BAT 32* (brojlery) i powołanie *BAT 31* (kury nioski) oraz sprzeczność BAT 28 z BAT 31,
- błędy w obliczeniu emisji amoniaku – po korekcie wskazanej przez Marszałka wskaźnik wynosi 0,081 kg/szt./rok, czyli więcej niż przyjęte w raporcie 0,08 kg (s. 4 opinii),
- błędy w modelowaniu odorów i brak oceny kumulacji,
- brak lokalizacji stanowisk pomiarowych – wg Marszałka ich brak „będzie skutkował odmową wydania pozwolenia zintegrowanego”.

Marszałek przypomina też (s. 9), że niespełnienie najlepszych dostępnych technik lub niedotrzymanie standardów jakości środowiska „obliguje organ właściwy do udzielenia pozwolenia zintegrowanego do odmowy jego udzielenia” (art. 186 ust. 1 pkt 1 w zw. z art. 204 ust. 1 ustawy z dnia 27 kwietnia 2001 r. – Prawo ochrony środowiska, t.j. Dz.U. 2026 poz. 1453, dalej: _POŚ_; konkluzje BAT: decyzja wykonawcza Komisji (UE) 2017/302 z 15 lutego 2017 r.).

== 2. Zły stan wód JCWP Moszczanka Właściwa – art. 81 ust. 3 ustawy OOŚ

Z raportu (s. 28–31) i uzgodnienia RZGW z 17 lipca 2026 r. wynika, że inwestycja leży w zlewni *JCWP RW200010254649 Moszczanka Właściwa*, która jest w złym stanie i jest zagrożona nieosiągnięciem celów środowiskowych, m.in. z powodu presji azotu, fosforu i BZT#sub(typographic: false, size: 0.75em)[5].

Inwestor planuje odprowadzać ok. *15 000 m³ wód opadowych rocznie* z ok. 2,5 ha powierzchni uszczelnionych – bez podczyszczania i retencji – w pobliżu rowu melioracyjnego oddalonego o 4 m od hal. Do tego dochodzi depozycja części z 37,7 Mg amoniaku emitowanego rocznie. Zagraża to osiągnięciu celów środowiskowych z art. 56 ustawy z dnia 20 lipca 2017 r. – Prawo wodne (t.j. Dz.U. 2026 poz. 1335).

Zgodnie z art. 81 ust. 3 ustawy OOŚ, jeżeli z oceny wynika, że przedsięwzięcie wpływa negatywnie na możliwość osiągnięcia celów środowiskowych z art. 56, 57, 59 i 61 Prawa wodnego, organ *odmawia* zgody na jego realizację, o ile nie są spełnione warunki z art. 68 pkt 1, 3 i 4 Prawa wodnego. Jednym z nich jest nadrzędny interes publiczny (pkt 3), którego prywatna ferma towarowa nie realizuje.

== 3. Gaz LPG – próg zakładu o zwiększonym ryzyku (50 Mg)

Inwestycja obejmuje *19 zbiorników LPG po 6 700 l* (razem 127 300 l). Raport (s. 55 i 127) podaje 48,654 Mg gazu, czyli 1,3 Mg poniżej progu 50 Mg. Wynik ten uzyskano, zakładając napełnienie zbiorników tylko w 70%. Na s. 127 raportu czytamy, że „koryguje się zapis maksymalnej ilości trzymanego gazu”, a uzasadnienie postanowienia RZGW z 17.07.2026 r. opisuje jeszcze 20 zbiorników – co przy tym samym założeniu daje 51,2 Mg.

Limit 70% nie wynika z żadnego przepisu. Zgodnie z § 44 rozporządzenia Ministra Rozwoju i Technologii z 17 grudnia 2021 r. w sprawie warunków technicznych dozoru technicznego dla niektórych urządzeń ciśnieniowych (Dz.U. 2022 poz. 68) zbiornik stały na propan-butan wolno napełnić do *85% pojemności*. Daje to *ok. 59 Mg gazu* (127 300 l × 0,85 × 0,546 kg/l – gęstość przyjęta w raporcie), czyli więcej niż próg *50 Mg* dla zakładu o zwiększonym ryzyku (poz. 18 tabeli 2 rozporządzenia Ministra Rozwoju z 29 stycznia 2016 r. w sprawie rodzajów i ilości substancji niebezpiecznych decydujących o zaliczeniu zakładu do zakładu o zwiększonym lub dużym ryzyku, Dz.U. 2016 poz. 138). Zgodnie z art. 248 ust. 2 POŚ o kwalifikacji decyduje przewidywana ilość substancji *mogącej znaleźć się w zakładzie*, a nie deklarowany sposób eksploatacji. Ani raport, ani postanowienie RDOŚ (pkt III.3) nie przewidują rozwiązania technicznego ani warunku, który ograniczałby napełnienie do 70%. Przeciwnie – w uzupełnieniu z 27.07.2026 r. (Ad. 3) inwestor wprost potwierdził wyłącznie deklaratywny charakter tego limitu: *„Gaz będzie napełniany na podstawie wskazań przepływomierza zamontowanego na pojeździe dostawczym. Inwestor będzie tankował do 70% objętości lub mniej.”*

Jednocześnie dla 2,35 ha hal i 19 zbiorników gazu nie zapewniono wody do gaszenia pożaru: deklarowane 9 m³/h ze studni to ok. 2,5 dm³/s. Dla obiektów gospodarki rolnej wymagane jest co najmniej 10 dm³/s (strefa pożarowa do 2 000 m²) albo 15 dm³/s (powyżej), a dla zbiorników z gazami palnymi – ilość z tabeli nr 4 (§ 6 ust. 7 i 9 rozporządzenia Ministra Spraw Wewnętrznych i Administracji z 24 lipca 2009 r. w sprawie przeciwpożarowego zaopatrzenia w wodę oraz dróg pożarowych, Dz.U. 2009 nr 124 poz. 1030). Zbiornika przeciwpożarowego nie zaprojektowano.

== 4. Sprzeczności w postanowieniu RDOŚ w Łodzi z 29 października 2026 r. (WOOŚ.4221.146.2025.MŁo.10)

Postanowienia RDOŚ nie da się przenieść do decyzji bez rozstrzygnięcia sprzeczności w samej sentencji:
- pkt I.1 dotyczy *sześciu* budynków inwentarskich, a pkt III.1 nakazuje wykonać *„cztery budynki inwentarskie”*;
- pkt II.28 zakazuje nocnej pracy wentylatorów szczytowych, a uzasadnienie (s. 9) zakłada ich pracę ciągłą w dzień i w nocy;
- pkt III.7 pomija zachodni ekran akustyczny o długości 42,6 m (ekran nr 6), który był częścią obliczeń akustycznych;
- postanowienie w ogóle nie odnosi się do wariantów przedsięwzięcia (art. 66 ust. 1 pkt 5–7 ustawy OOŚ).

== 5. Pomiot kurzy (6 594–8 007 Mg rocznie) – sprzeczne warunki organów i niekompletna umowa

Organy współdziałające zajęły wykluczające się stanowiska co do postępowania z pomiotem (198–215 Mg azotu rocznie):
- *RZGW* (pkt I.22 postanowienia z 17.07.2026 r.) zakazało nawożenia pól i nakazało przekazywanie całości do biogazowni;
- *PPIS* (opinia z 06.11.2026 r., s. 7) zakazał magazynowania obornika w kurnikach;
- *RDOŚ* (pkt II.17) takie magazynowanie dopuścił, a inwestor w piśmie z 25.09.2026 r. odmówił rezygnacji z niego.

Po trzech uzupełnieniach raportu z lipca–września 2026 r., w tym po dodaniu studni głębinowej, RZGW nie wydało nowego postanowienia uzgadniającego. Ograniczyło się do jednozdaniowego pisma z 16.10.2026 r.

Jedyna umowa na odbiór pomiotu (zał. 13, umowa przedwstępna z biogazownią z 25.11.2025 r., z odręcznym wpisem „9000 Mg/rok”) ma puste kluczowe pola: okres obowiązywania, rodzaj nawozu, zawartość azotu i formę rozliczenia. Nie dowodzi więc, że odbiór pomiotu jest zapewniony.

== 6. Hałas – przekroczenie normy w obliczeniach inwestora i pominięta zabudowa

Wydruki obliczeń akustycznych inwestora (zał. 18a i 18c, punkt 1 – granica dz. nr 216/3, zabudowa jednorodzinna) wykazują w porze dnia *50,1 dB przy dopuszczalnych 50,0 dB* (rozporządzenie Ministra Środowiska z 14 czerwca 2007 r. w sprawie dopuszczalnych poziomów hałasu w środowisku, t.j. Dz.U. 2014 poz. 112). W modelu pominięto ponadto:
- dz. nr 116/3 i 116/4, położone naprzeciwko 24 wentylatorów szczytowych (89 dB) – w opinii akustycznej Burmistrza z 24.07.2025 r. (s. 2) zaliczone do terenów o normie 50/40 dB;
- osiedle „Osada Modrzewek” (dz. 219/1–219/8, 220/1), dla którego warunki zabudowy wydano przed złożeniem wniosku o kurniki;
- budynek mieszkalny na dz. 213/5 (pozwolenie na budowę nr 173/2024 z 10.04.2024 r., znak: GBR.6740.135.2024.JA).

== 7. Kumulacja – pominięte fermy drobiu i nieaktualny status chlewni na dz. 214

Z Rejestru Wniosków, Decyzji i Zgłoszeń GUNB (stan na 10.12.2026 r.) wynika, że raport pomija lub błędnie przedstawia obiekty istotne dla oceny oddziaływań skumulowanych (art. 66 ust. 1 ustawy OOŚ, art.~77 §~1~KPA):
- fermę brojlerów w *Stanisławowie*, ok. 500 m od inwestycji (dz. 210–213, obręb 0028; pozwolenie na budowę nr 479/2020 z 01.07.2020 r., znak: GBR.6740.348.2020.JA; kubatura 13 940 m³);
- obiekt drobiarski w Modrzewku (dz. 191/9 i 198/3, obręb 0023; pozwolenie na budowę nr 451/2023 z 22.09.2023 r., znak: GBR.6740.379.2023.JA; kubatura 1 489 m³);
- chlewnię inwestora na *dz. 214* (decyzja środowiskowa z 17.05.2018 r., znak: RB.6220.6.19.2017.MJ), którą raport opisuje jako „w trakcie realizacji”. Tymczasem wniosek o pozwolenie na budowę (GBR.6740.810.2019.JA z 30.08.2019 r.) pozostawiono bez rozpatrzenia, a do 10.12.2026 r. nie wydano żadnego pozwolenia. Zgodnie z art. 72 ust. 3 ustawy OOŚ wniosek o pozwolenie na budowę składa się w ciągu 6 lat od dnia, w którym decyzja środowiskowa stała się ostateczna (do 10 lat, jeżeli przed upływem 6 lat organ wydał postanowienie o aktualności warunków – ust. 4 i 4a). Wniosek pozostawiony bez rozpatrzenia nie zachowuje tego terminu, a nie wiadomo o ponownym wniosku ani o takim postanowieniu. Termin liczony od uostatecznienia decyzji z 17.05.2018 r. upłynął więc w 2024 r., a decyzja nie może być podstawą realizacji tej chlewni.

#v(2pt)
#line(length: 100%, stroke: 0.5pt + rule)

== Wnioski

Wnoszę o:
+ uwzględnienie powyższych okoliczności w postępowaniu, w tym rozważenie odmowy wydania decyzji na podstawie art. 81 ust. 3 ustawy OOŚ;
+ w razie dalszego prowadzenia postępowania – przed ogłoszeniem udziału społeczeństwa:
  - wyjaśnienie wszystkich 23 zastrzeżeń Marszałka Województwa Łódzkiego,
  - usunięcie sprzeczności między stanowiskami RDOŚ, PPIS i RZGW,
  - ponowne wystąpienie do RDOŚ i RZGW o uzgodnienie warunków realizacji przedsięwzięcia w zakresie zmienionym uzupełnieniami.

Szczegółowe uwagi oraz wniosek o przeprowadzenie rozprawy administracyjnej otwartej dla społeczeństwa (art. 36 ustawy OOŚ) złożę w terminie 30 dni od publikacji obwieszczenia z art. 33 ust. 1 ustawy OOŚ.

== Wniosek o udostępnienie informacji

Na podstawie art. 8 ust. 1 ustawy OOŚ oraz ustawy z dnia 6 września 2001 r. o dostępie do informacji publicznej (t.j. Dz.U. 2022 poz. 902 ze zm.) wnoszę o udostępnienie informacji, czy Burmistrz Wolborza wydał postanowienie z art. 72 ust. 4 i 4a ustawy OOŚ o aktualności warunków realizacji przedsięwzięcia (co przedłuża z 6 do 10 lat termin z ust. 3) dla decyzji o środowiskowych uwarunkowaniach z 17.05.2018 r. (znak: RB.6220.6.19.2017.MJ) – chlewnia na dz. 214 w Modrzewku.

Informację proszę przekazać na mój adres do doręczeń elektronicznych: *#ade-text*.

#v(16pt)

#align(right)[
  #block(breakable: false, width: 6.5cm)[
    #set par(justify: false)
    Z poważaniem
    #v(26pt)
    #line(length: 100%, stroke: (dash: "dotted", thickness: 0.6pt, paint: muted))
    #v(-5pt)
    #align(center)[#text(size: 9pt, fill: muted)[Paweł Sierszeń]]
  ]
]
