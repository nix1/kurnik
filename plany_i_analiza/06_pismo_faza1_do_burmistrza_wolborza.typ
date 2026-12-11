#set document(
  title: "Pismo w sprawie ZOS.6220.10.2025.MJ – Burmistrz Wolborza",
  author: "Paweł Sierszeń",
)

#let ink = rgb("#111827")
#let muted = rgb("#4b5563")
#let navy = rgb("#1e3a5f")
#let rule = rgb("#d1d5db")

#set page(
  paper: "a4",
  margin: (top: 2.0cm, bottom: 2.0cm, left: 2.2cm, right: 2.0cm),
  footer: context {
    set text(size: 8pt, fill: muted)
    [Dot. sprawy: ZOS.6220.10.2025.MJ · Modrzewek, gm. Wolbórz]
    h(1fr)
    [Strona #counter(page).display() z #counter(page).final().first()]
  },
)

#set text(font: ("Helvetica Neue", "Arial"), size: 10pt, lang: "pl", fill: ink)
#set par(justify: true, leading: 0.62em, spacing: 0.85em)
#set list(indent: 8pt, body-indent: 6pt, spacing: 0.45em)
#set enum(indent: 8pt, body-indent: 6pt, spacing: 0.55em)

#show heading.where(level: 2): it => {
  v(7pt)
  block(breakable: false, below: 4pt)[
    #text(size: 10pt, weight: "bold", fill: navy, it.body)
  ]
}

// ─── Data i miejscowość ────────────────────────────────────
#align(right)[
  Modrzewek, dnia #box(width: 1.4cm, stroke: (bottom: 0.5pt + muted)) grudnia 2026 r.
]

#v(10pt)

// ─── Nadawca i adresat ─────────────────────────────────────
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.2cm,
  [
    #text(size: 8.5pt, fill: muted, weight: "medium")[NADAWCA] \
    *Paweł Sierszeń* \
    Modrzewek 53a, 97-320 Wolbórz \
    e-mail: pawelsierszen\@gmail.com \
    tel.: +48 607 947 496
  ],
  [
    #text(size: 8.5pt, fill: muted, weight: "medium")[ADRESAT] \
    *Burmistrz Wolborza* \
    Urząd Miejski w Wolborzu \
    pl. Jagiełły 28, 97-320 Wolbórz \
    #text(size: 9pt, fill: muted)[*(Referat Ochrony Środowiska – do akt sprawy)*]
  ],
)

#v(12pt)

#block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 2pt + navy, rest: 0.4pt + rule),
  inset: (x: 10pt, y: 7pt),
)[
  #set par(justify: false, leading: 0.55em)
  #text(size: 9pt)[
    *Dotyczy:* postępowania w sprawie wydania decyzji o środowiskowych uwarunkowaniach dla przedsięwzięcia polegającego na budowie 6 kurników (471 000 szt. brojlerów/cykl, 1 884 DJP) na dz. nr 215 i 216/2, obręb 0023 Modrzewek \
    *Znak sprawy:* *ZOS.6220.10.2025.MJ*
  ]
]

#v(10pt)

#align(center)[
  #text(size: 11pt, weight: "bold", fill: navy)[
    PISMO W SPRAWIE ISTOTNYCH PRZESZKÓD PRAWNYCH I DOWODOWYCH UNIEMOŻLIWIAJĄCYCH WYDANIE DECYZJI POZYTYWNEJ ORAZ WNIOSEK O UDOSTĘPNIENIE INFORMACJI PUBLICZNEJ
  ]
]

#v(8pt)

Szanowny Panie Burmistrzu,

w nawiązaniu do pisma z dnia 10 grudnia 2026 r. (znak: ZOS.604.5.2026.MJ), z którego wynika, że postępowanie dowodowe w sprawie ZOS.6220.10.2025.MJ nadal trwa, a obowiązkowe obwieszczenie o 30-dniowym udziale społeczeństwa (art. 33 ust. 1 ustawy z dnia 3 października 2008 r. o udostępnianiu informacji o środowisku i jego ochronie, udziale społeczeństwa w ochronie środowiska oraz o ocenach oddziaływania na środowisko – t.j. Dz.U. 2026 poz. 670, dalej: *ustawa OOŚ*) nie zostało jeszcze opublikowane, jako mieszkaniec sołectwa Modrzewek zwracam uwagę Organu na *siedem zasadniczych przeszkód prawnych i faktycznych* wynikających wprost z akt sprawy oraz rejestrów publicznych.

Przeszkody te mają charakter merytoryczny i ustrojowy – nie mogą zostać usunięte w drodze zwykłego sprostowania, a wydanie pozytywnej decyzji środowiskowej przy obecnym stanie akt skutkowałoby jej rażącą wadliwością w rozumieniu art. 7, art. 77 § 1 i art. 80 KPA oraz art. 80–81 ustawy OOŚ.

== 1. Nierozstrzygnięte 23 zarzuty Marszałka Województwa Łódzkiego i zapowiedź obligatoryjnej odmowy pozwolenia zintegrowanego (IPPC)

W dniu 26 listopada 2026 r. – już *po* wydaniu uzgodnień i opinii przez RZGW, RDOŚ oraz PPIS – do akt wpłynęła opinia Marszałka Województwa Łódzkiego z dnia 25 listopada 2026 r. (znak: KLSIV.7220.57.2025.KM), zawierająca *23 szczegółowe zastrzeżenia* (m.in. całkowite pominięcie *BAT 32* dla brojlerów i błędne powołanie *BAT 31* dla kur niosek, sprzeczność BAT 28 z BAT 31, przekroczenie BAT-AEL dla amoniaku, błędy w modelowaniu odorów i kumulacji). Organ właściwy do wydania pozwolenia zintegrowanego wprost wskazał (str. 9 opinii), że przy obecnych założeniach inwestycja nie spełnia wymogów Konkluzji BAT (Decyzja wykonawcza Komisji (UE) 2017/302), co skutkowałoby *obligatoryjną odmową wydania pozwolenia zintegrowanego* (art. 186 pkt 2 w zw. z art. 204 ust. 1 Prawa ochrony środowiska). Z uwagi na późniejszy wpływ opinii Marszałka żaden z organów uzgadniających (RDOŚ, RZGW, PPIS) nie mógł się do tych ustaleń odnieść.

== 2. Obligatoryjna przesłanka odmowy wydania DŚU z art. 81 ust. 3 ustawy OOŚ (zły stan JCWP Moszczanka Właściwa)

Zarówno z raportu OOŚ (str. 28–31), jak i z uzgodnienia Dyrektora RZGW w Warszawie z dnia 17 lipca 2026 r. wynika, że inwestycja położona jest w zlewni jednolitej części wód powierzchniowych *JCWP RW200010254649 Moszczanka Właściwa*, znajdującej się w *złym stanie wód*, zagrożonej nieosiągnięciem celów środowiskowych m.in. z powodu presji związków *azotu, fosforu i BZT#sub[5]*. Planowane odprowadzanie ok. *15 000 m³/rok* niepodczyszczonych i nieretencjonowanych wód opadowych z ok. 2,5 ha powierzchni uszczelnionych w bezpośrednim sąsiedztwie rowu melioracyjnego (4 m od hal) oraz depozycja *37,7 Mg/rok amoniaku* stanowią bezpośrednie ryzyko pogorszenia stanu tych wód (naruszenie art. 56, 59 i 61 Prawa wodnego). W świetle *art. 81 ust. 3 ustawy OOŚ* organ właściwy *odmawia* wydania zgody na realizację przedsięwzięcia, jeżeli z oceny wynika, że może ono spowodować nieosiągnięcie celów środowiskowych, a w przypadku prywatnej fermy przemysłowej brak jest przesłanek do zastosowania odstępstwa z art. 68 Prawa wodnego (brak nadrzędnego interesu publicznego).

== 3. Przekroczenie progu Zakładu o Zwiększonym Ryzyku poważnej awarii przemysłowej (ZZR – 50 Mg LPG, art. 248 POŚ)

Inwestycja obejmuje *19 zbiorników naziemnych LPG po 6 700 l każdy* (łączna pojemność wodna: *127 300 l*). W raporcie wykazano masę gazu 48,654 Mg (tuż poniżej progu 50 Mg) wyłącznie poprzez przyjęcie sztucznie zaniżonego napełnienia *70%*. Zgodnie z przepisami dozorowymi maksymalne techniczne napełnienie zbiorników LPG wynosi *85%*, co daje *ok. 59,08 Mg gazu LPG* (ponad próg *50 Mg* określony dla Zakładów o Zwiększonym Ryzyku w rozporządzeniu MR z dnia 29 stycznia 2016 r., Dz.U. 2016 poz. 138, i art. 248 POŚ) – i to bez uwzględnienia reguły sumowania ze zbiornikiem oleju napędowego 5 m³. Jednocześnie dla obiektu o powierzchni zabudowy ponad 2,35 ha i 19 zbiornikach LPG nie zapewniono wymaganej wody przeciwpożarowej (wydajność projektowanej studni 9 m³/h to zaledwie 2,5 dm³/s wobec wymogu 10–20 dm³/s, brak zbiornika ppoż.).

== 4. Wewnętrznie sprzeczna sentencja wiążącego postanowienia RDOŚ w Łodzi z 29 października 2026 r. (WOOŚ.4221.146.2025.MŁo.10)

Wiążące uzgodnienie RDOŚ obarczone jest wewnętrznymi sprzecznościami uniemożliwiającymi jego bezpośrednie przeniesienie do decyzji środowiskowej:
- w *pkt I.1* uzgodniono realizację *sześciu* budynków inwentarskich, natomiast w *pkt III.1* nałożono warunek wykonania *„czterech budynków inwentarskich”*;
- w *pkt II.28* zakazano nocnej pracy wentylatorów szczytowych, podczas gdy uzasadnienie na *str. 9* zakłada ich pracę ciągłą w porze dnia i nocy;
- w *pkt III.7* pominięto zachodni ekran akustyczny o długości 42,6 m (Ekran nr 6), mimo że stanowił on element obliczeń akustycznych;
- w całym 14-stronicowym postanowieniu ani razu nie oceniono wariantowania przedsięwzięcia (art. 66 ust. 1 pkt 5–7 OOŚ).

== 5. Nierozwiązywalna kolizja warunków PPIS, RDOŚ i RZGW w zakresie gospodarki pomiotem (6 594–8 007 Mg/rok) oraz wady umowy (Zał. 13)

Organy współdziałające zajęły wzajemnie wykluczające się stanowiska co do postępowania z ok. 6 594–8 007 Mg/rok pomiotu kurzego (198–215 Mg N/rok):
- *RZGW* (pkt I.22 postanowienia z 17.07.2026 r.) zakazało nawożenia pól (wobec braku chętnych rolników) i nakazało 100% przekazywania do biogazowni; ponadto po trzech istotnych uzupełnieniach raportu z VII–IX 2026 r. (w tym wprowadzeniu studni głębinowej) RZGW nie wydało nowego postanowienia, poprzestając na jednozdaniowym piśmie z 16.10.2026 r. (naruszenie art. 77 ust. 3 OOŚ i art. 106 § 5 KPA);
- *PPIS* (str. 7 opinii z 06.11.2026 r.) *kategorycznie zakazał* magazynowania obornika w budynkach kurników, podczas gdy *RDOŚ* (pkt II.17) takie magazynowanie dopuścił, a inwestor w piśmie z 25.09.2026 r. odmówił rezygnacji z tego rozwiązania;
- przedłożona umowa przedwstępna zbycia nawozu (Zał. 13 z 25.11.2025 r., z odręcznym wpisem 9000 Mg/rok) nie spełnia wymogów *art. 3 ust. 3 ustawy o nawozach i nawożeniu* – nie zawiera okresu obowiązywania (`od ... do ...`), rodzaju nawozu, zawartości azotu (`- kg/t`) ani formy rozliczenia.

== 6. Przekroczenie normy hałasu we własnych obliczeniach LEQ inwestora oraz pominięcie chronionej zabudowy

We własnych wydrukach obliczeń akustycznych inwestora (Zał. 18a i Zał. 18c, Pkt 1 – granica dz. nr *216/3*, zabudowa mieszkaniowa jednorodzinna) wykazano *przekroczenie dopuszczalnego poziomu hałasu w porze dnia: 50,1 dB przy normie 50,0 dB* (rozporządzenie MŚ z 14.06.2007 r., t.j. Dz.U. 2014 poz. 112). Ponadto w modelu akustycznym pominięto:
- działki nr *116/3 i 116/4* (położone bezpośrednio na wschód, naprzeciwko 24 wentylatorów szczytowych 89 dB), mimo że w opinii akustycznej Burmistrza Wolborza z 24.07.2025 r. (str. 2) zakwalifikowano je do terenów o normie *50/40 dB*;
- planowane osiedle mieszkaniowe *„Osada Modrzewek”* (dz. 219/1–219/8, 220/1), dla którego decyzje WZ wydano przed złożeniem wniosku o kurniki;
- nowy budynek mieszkalny na sąsiedniej dz. *213/5* (pozwolenie na budowę nr *173/2024* z 10.04.2024 r., znak: GBR.6740.135.2024.JA).

== 7. Brak w analizie skumulowanej udokumentowanych ferm drobiu oraz nieprawdziwy status chlewni na dz. 214 (dane RWDZ GUNB)

Z publicznego Rejestru Wniosków, Decyzji i Zgłoszeń (*RWDZ GUNB*, stan na 10.12.2026 r.) wynikają fakty pominięte lub przedstawione niezgodnie z prawdą w raporcie OOŚ (naruszenie art. 66 ust. 1 pkt 3b OOŚ i art. 77 § 1 KPA):
- w raporcie całkowicie pominięto istniejącą dużą fermę brojlerów w sąsiednim *Stanisławowie* (~500 m, dz. 210–213 obr. 0028, pozwolenie na budowę nr *479/2020* z 01.07.2020 r., znak: GBR.6740.348.2020.JA, kubatura *13 940 m³*) oraz drugi obiekt drobiarski w samym *Modrzewku* (dz. 191/9, 198/3 obr. 0023, pozwolenie na budowę nr *451/2023* z 22.09.2023 r., znak: GBR.6740.379.2023.JA, kubatura 1 489 m³);
- twierdzenie raportu, że sąsiednia chlewnia inwestora na *dz. 214* (DŚU z 17.05.2018 r., znak: RB.6220.6.19.2017.MJ) *„jest w trakcie realizacji”*, jest sprzeczne z rejestrem GUNB: wniosek inwestora nr *GBR.6740.810.2019.JA* z 30.08.2019 r. dotyczący dz. 214 (kubatura 7 950 m³) został pozostawiony *bez rozpatrzenia* (po nieuzupełnionym wezwaniu z 12.09.2019 r.), a do 10.12.2026 r. nie wydano żadnego pozwolenia na budowę tej chlewni. Oznacza to, że 6-letni termin ważności DŚU z 2018 r. (art. 72 ust. 3 ustawy OOŚ) upłynął w czerwcu 2024 r.

#v(4pt)
#line(length: 100%, stroke: 0.5pt + rule)

== Wnioski

Mając na uwadze powyższe, wnoszę o:
+ *Uwzględnienie wskazanych wyżej przeszkód prawnych i dowodowych w toku prowadzonego postępowania* – w tym w szczególności rozważenie odmowy wydania decyzji środowiskowej na podstawie *art. 81 ust. 3 ustawy OOŚ*, a w przypadku dalszego procedowania – uprzednie wyjaśnienie wszystkich 23 zastrzeżeń Marszałka Województwa Łódzkiego, usunięcie sprzeczności między RDOŚ, PPIS i RZGW oraz *ponowienie uzgodnień* przez RDOŚ i RZGW w formie nowych postanowień przed ogłoszeniem udziału społeczeństwa.
+ *Zastrzegam*, że szczegółowe uwagi i wnioski merytoryczne mieszkańców oraz wniosek o przeprowadzenie *rozprawy administracyjnej otwartej dla społeczeństwa (art. 36 ustawy OOŚ)* zostaną złożone w ustawowym 30-dniowym terminie po publikacji obwieszczenia z *art. 33 ust. 1 ustawy OOŚ*.
+ *Na podstawie art. 67 ust. 1 ustawy z dnia 27 marca 2003 r. o planowaniu i zagospodarowaniu przestrzennym oraz ustawy o dostępie do informacji publicznej wnoszę ponadto o udostępnienie (drogą elektroniczną na adres pawelsierszen\@gmail.com):*
  - informacji, czy Burmistrz Wolborza wydał kiedykolwiek postanowienie w trybie *art. 72 ust. 4 ustawy OOŚ* przedłużające z 6 do 10 lat ważność decyzji o środowiskowych uwarunkowaniach z dnia 17.05.2018 r. (znak: RB.6220.6.19.2017.MJ) dla chlewni na dz. 214 w Modrzewku;
  - wyciągu z jawnego *rejestru decyzji o warunkach zabudowy (WZ)* wydanych w latach 2020–2026 dla działek położonych w obrębie 0023 Modrzewek (w szczególności dla działek: 219/1–219/8, 220/1–220/4, 216/3–216/5, 116/3–116/4, 213/5, 214, 215, 216/2).

#v(18pt)

#align(right)[
  #block(breakable: false, width: 6.5cm)[
    Z poważaniem,
    #v(24pt)
    #line(length: 100%, stroke: (dash: "dotted", thickness: 0.6pt, paint: muted))
    #v(-4pt)
    #align(center)[#text(size: 8.5pt, fill: muted)[*(Paweł Sierszeń)*]]
  ]
]
