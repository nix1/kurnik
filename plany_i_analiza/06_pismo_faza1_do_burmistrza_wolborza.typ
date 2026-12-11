// ─── Dane do uzupełnienia ──────────────────────────────────
// Adres do doręczeń elektronicznych (e-Doręczenia), format AE:PL-XXXXX-XXXXX-XXXXX-XX.
// Dopóki jest none, w piśmie widać czerwone pole do uzupełnienia.
#let ade = none
// Data pisma, np. "15 grudnia 2026 r."; none = puste miejsce do wpisania ręcznie.
#let data-pisma = none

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

Jako mieszkaniec Modrzewka wskazuję poniżej siedem okoliczności wynikających z akt sprawy i rejestrów publicznych. Moim zdaniem nie da się ich usunąć poprawkami redakcyjnymi raportu. Wydanie decyzji bez ich wyjaśnienia naruszałoby art. 7, art. 77 § 1 i art. 80 KPA oraz art. 80–81 ustawy OOŚ.

== 1. Opinia Marszałka Województwa Łódzkiego – 23 nierozstrzygnięte zastrzeżenia

Opinia Marszałka z 25 listopada 2026 r. (znak: KLSIV.7220.57.2025.KM) wpłynęła 26 listopada 2026 r., już po wydaniu uzgodnień i opinii RZGW, RDOŚ i PPIS. Organy te nie mogły się więc do niej odnieść. Opinia zawiera 23 zastrzeżenia, m.in.:
- pominięcie konkluzji *BAT 32* (brojlery) i powołanie *BAT 31* (kury nioski) oraz sprzeczność BAT 28 z BAT 31,
- błędy w obliczeniu emisji amoniaku – po korekcie wskazanej przez Marszałka wskaźnik wynosi 0,081 kg/szt./rok, czyli więcej niż przyjęte w raporcie 0,08 kg (s. 4 opinii),
- błędy w modelowaniu odorów i brak oceny kumulacji,
- brak lokalizacji stanowisk pomiarowych – wg Marszałka ich brak „będzie skutkował odmową wydania pozwolenia zintegrowanego”.

Marszałek przypomina też (s. 9), że niespełnienie najlepszych dostępnych technik lub niedotrzymanie standardów jakości środowiska „obliguje organ właściwy do udzielenia pozwolenia zintegrowanego do odmowy jego udzielenia” (art. 204 ust. 1 Prawa ochrony środowiska; decyzja wykonawcza Komisji (UE) 2017/302).

== 2. Zły stan wód JCWP Moszczanka Właściwa – art. 81 ust. 3 ustawy OOŚ

Z raportu (s. 28–31) i uzgodnienia RZGW z 17 lipca 2026 r. wynika, że inwestycja leży w zlewni *JCWP RW200010254649 Moszczanka Właściwa*, która jest w złym stanie i jest zagrożona nieosiągnięciem celów środowiskowych, m.in. z powodu presji azotu, fosforu i BZT#sub(typographic: false, size: 0.75em)[5].

Inwestor planuje odprowadzać ok. *15 000 m³ wód opadowych rocznie* z ok. 2,5 ha powierzchni uszczelnionych – bez podczyszczania i retencji – w pobliżu rowu melioracyjnego oddalonego o 4 m od hal. Do tego dochodzi depozycja części z 37,7 Mg amoniaku emitowanego rocznie. Zagraża to osiągnięciu celów środowiskowych z art. 56 Prawa wodnego.

Zgodnie z art. 81 ust. 3 ustawy OOŚ organ *odmawia* zgody na realizację przedsięwzięcia, które może spowodować nieosiągnięcie celów środowiskowych, chyba że zachodzą przesłanki z art. 68 Prawa wodnego. Prywatna ferma towarowa nie realizuje nadrzędnego interesu publicznego, więc odstępstwo z art. 68 nie ma zastosowania.

== 3. Gaz LPG – próg zakładu o zwiększonym ryzyku (50 Mg)

Inwestycja obejmuje *19 zbiorników LPG po 6 700 l* (razem 127 300 l). Raport (s. 127) podaje 48,654 Mg gazu, czyli tuż poniżej progu 50 Mg. Wynik ten uzyskano, przyjmując napełnienie zbiorników tylko w 70%.

Dopuszczalne napełnienie zbiorników LPG wynosi 85%, co daje *ok. 59 Mg gazu* – powyżej progu 50 Mg dla zakładu o zwiększonym ryzyku (art. 248 Prawa ochrony środowiska; rozporządzenie Ministra Rozwoju z 29 stycznia 2016 r., Dz.U. 2016 poz. 138). O kwalifikacji zakładu decyduje ilość substancji, która może się w nim znajdować, a nie deklarowany sposób eksploatacji.

Jednocześnie dla 2,35 ha hal i 19 zbiorników gazu nie zapewniono wody do gaszenia pożaru: deklarowane 9 m³/h ze studni to ok. 2,5 dm³/s, wobec wymaganych 10–20 dm³/s. Zbiornika przeciwpożarowego nie zaprojektowano.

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

Wydruki obliczeń akustycznych inwestora (zał. 18a i 18c, punkt 1 – granica dz. nr 216/3, zabudowa jednorodzinna) wykazują w porze dnia *50,1 dB przy dopuszczalnych 50,0 dB* (rozporządzenie Ministra Środowiska z 14 czerwca 2007 r., t.j. Dz.U. 2014 poz. 112). W modelu pominięto ponadto:
- dz. nr 116/3 i 116/4, położone naprzeciwko 24 wentylatorów szczytowych (89 dB) – w opinii akustycznej Burmistrza z 24.07.2025 r. (s. 2) zaliczone do terenów o normie 50/40 dB;
- osiedle „Osada Modrzewek” (dz. 219/1–219/8, 220/1), dla którego warunki zabudowy wydano przed złożeniem wniosku o kurniki;
- budynek mieszkalny na dz. 213/5 (pozwolenie na budowę nr 173/2024 z 10.04.2024 r., znak: GBR.6740.135.2024.JA).

== 7. Kumulacja – pominięte fermy drobiu i nieaktualny status chlewni na dz. 214

Z Rejestru Wniosków, Decyzji i Zgłoszeń GUNB (stan na 10.12.2026 r.) wynika, że raport pomija lub błędnie przedstawia obiekty istotne dla oceny oddziaływań skumulowanych (art. 66 ust. 1 ustawy OOŚ, art. 77 § 1 KPA):
- fermę brojlerów w *Stanisławowie*, ok. 500 m od inwestycji (dz. 210–213, obręb 0028; pozwolenie na budowę nr 479/2020 z 01.07.2020 r., znak: GBR.6740.348.2020.JA; kubatura 13 940 m³);
- obiekt drobiarski w Modrzewku (dz. 191/9 i 198/3, obręb 0023; pozwolenie na budowę nr 451/2023 z 22.09.2023 r., znak: GBR.6740.379.2023.JA; kubatura 1 489 m³);
- chlewnię inwestora na *dz. 214* (decyzja środowiskowa z 17.05.2018 r., znak: RB.6220.6.19.2017.MJ), którą raport opisuje jako „w trakcie realizacji”. Tymczasem wniosek o pozwolenie na budowę (GBR.6740.810.2019.JA z 30.08.2019 r.) pozostawiono bez rozpatrzenia, a do 10.12.2026 r. nie wydano żadnego pozwolenia. Sześcioletni termin z art. 72 ust. 3 ustawy OOŚ upłynął więc w 2024 r., a decyzja z 2018 r. nie może być podstawą realizacji tej chlewni.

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

Na podstawie art. 8 ust. 1 ustawy OOŚ, art. 67 ustawy z dnia 27 marca 2003 r. o planowaniu i zagospodarowaniu przestrzennym oraz ustawy z dnia 6 września 2001 r. o dostępie do informacji publicznej wnoszę o udostępnienie:
+ informacji, czy Burmistrz Wolborza wydał postanowienie na podstawie art. 72 ust. 4 ustawy OOŚ przedłużające z 6 do 10 lat termin z art. 72 ust. 3 dla decyzji o środowiskowych uwarunkowaniach z 17.05.2018 r. (znak: RB.6220.6.19.2017.MJ) – chlewnia na dz. 214 w Modrzewku;
+ wyciągu z rejestru decyzji o warunkach zabudowy wydanych w latach 2020–2026 dla działek w obrębie 0023 Modrzewek, w szczególności dz. nr 116/3–116/4, 213/5, 214, 215, 216/2, 216/3–216/5, 219/1–219/8 i 220/1–220/4.

Informacje proszę przekazać na mój adres do doręczeń elektronicznych: \
#ade-text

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
