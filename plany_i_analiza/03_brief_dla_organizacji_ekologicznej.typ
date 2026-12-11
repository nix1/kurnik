#set document(
  title: "Brief prawno-środowiskowy – Ferma drobiu Modrzewek (ZOS.6220.10.2025.MJ)",
  author: "Mieszkańcy sołectwa Modrzewek i okolic",
)

#let navy = rgb("#1e3a5f")
#let accent = rgb("#b91c1c")
#let ink = rgb("#1f2937")
#let muted = rgb("#6b7280")
#let rule = rgb("#d1d5db")
#let tint = rgb("#f3f6fa")

#set page(
  paper: "a4",
  margin: (top: 1.45cm, bottom: 1.35cm, x: 1.7cm),
  header: context {
    if counter(page).get().first() > 1 {
      set text(size: 7.5pt, fill: muted)
      [Brief dla organizacji ekologicznej · sprawa ZOS.6220.10.2025.MJ · Modrzewek, gm. Wolbórz]
      h(1fr)
      [#counter(page).display() / #counter(page).final().first()]
      v(-4pt)
      line(length: 100%, stroke: 0.4pt + rule)
    }
  },
)

#set text(font: ("Helvetica Neue", "Arial"), size: 9pt, lang: "pl", fill: ink)
#set par(justify: false, leading: 0.6em, spacing: 0.9em)
#set list(indent: 2pt, body-indent: 6pt, spacing: 0.6em)
#set enum(indent: 2pt, body-indent: 6pt, spacing: 0.6em)

#show heading.where(level: 2): it => {
  v(10pt)
  block(below: 7pt)[
    #text(size: 11pt, weight: "bold", fill: navy, it.body)
  ]
}

// Etykieta + wartość w tabeli faktów
#let fact(label, value) = (
  text(size: 7.5pt, fill: muted, weight: "medium", upper(label)),
  value,
)

// Jeden zarzut: numer | tytuł, opis, źródło
#let zarzut(n, title, body, source) = block(
  breakable: false,
  width: 100%,
  inset: (y: 6pt),
  stroke: (top: 0.4pt + rule),
  grid(
    columns: (18pt, 1fr),
    column-gutter: 8pt,
    text(size: 13pt, weight: "bold", fill: navy, str(n)),
    [
      #text(size: 9.5pt, weight: "bold", title)
      #v(-3pt)
      #body
      #v(-3pt)
      #text(size: 7.5pt, fill: muted)[Źródło: #source]
    ],
  ),
)

// ─── Nagłówek ──────────────────────────────────────────────

#text(size: 8pt, fill: muted, weight: "medium")[
  BRIEF DLA ORGANIZACJI EKOLOGICZNEJ · SPRAWA ZOS.6220.10.2025.MJ
]
#v(-2pt)
#text(size: 17pt, weight: "bold", fill: navy)[
  Ferma brojlerów 1 884 DJP w Modrzewku – prośba o przystąpienie do postępowania na prawach strony
]
#v(-4pt)
#text(size: 10pt, fill: muted)[
  Postępowanie o decyzję środowiskową, Burmistrz Wolborza · art. 44 ust. 1 ustawy OOŚ
]

#v(4pt)

// Stan sprawy – najważniejsza informacja
#block(
  width: 100%,
  fill: rgb("#fef2f2"),
  stroke: (left: 2.5pt + accent),
  inset: (x: 10pt, y: 8pt),
)[
  #text(weight: "bold", fill: accent)[Stan na 10.12.2026:]
  obwieszczenie o udziale społeczeństwa (art. 33 ust. 1 OOŚ) *jeszcze nie zostało opublikowane* – potwierdza to pismo UM Wolbórz z 10.12.2026 (ZOS.604.5.2026.MJ). Organizacja może przygotować się do przystąpienia przed otwarciem 30-dniowego terminu.
]

#v(2pt)

// Fakty
#block(width: 100%, fill: tint, inset: 10pt, radius: 2pt)[
  #grid(
    columns: (2.6cm, 1fr, 2.6cm, 1fr),
    column-gutter: 8pt,
    row-gutter: 7pt,
    ..fact("Inwestycja", [6 kurników, 471 000 brojlerów/cykl (3,297 mln/rok), *1 884 DJP* – ok. 9× próg IPPC]),
    ..fact("Lokalizacja", [dz. 215 i 216/2, obręb Modrzewek; brak MPZP; *20 m od OChK Doliny Wolbórki*]),
    ..fact("Organ", [Burmistrz Wolborza, ZOS.6220.10.2025.MJ; wszczęcie 03/16.10.2025]),
    ..fact("Kumulacja", [chlewnia inwestora na dz. 214 (231,56 DJP) i dz. 130; ferma 8 kurników w Stanisławowie (~500 m) i kurnik w Modrzewku (dz. 191/9, 198/3)]),
    ..fact("Opinie organów", [RZGW 17.07.2026 · RDOŚ 29.10.2026 · PPIS 06.11.2026 · Marszałek 25.11.2026 (*23 zarzuty*)]),
    ..fact("Akta", [raport 241 s., 3 uzupełnienia, opinie, uzgodnienia, arkusze i modelowanie – po OCR i analizie]),
  )
]

== Dlaczego zwracamy się teraz

Prosimy o rozważenie przystąpienia Państwa organizacji do postępowania o wydanie decyzji o środowiskowych uwarunkowaniach (art. 44 ust. 1 OOŚ). To jedna z największych planowanych ferm brojlerów w powiecie piotrkowskim: 1 884 DJP, ok. 2,5 ha powierzchni uszczelnionej.

- *Termin jest jeszcze przed nami.* Przystąpienie na etapie udziału społeczeństwa daje prawo odwołania do SKO i skargi do WSA.
- *Akta są kompletne i przeanalizowane.* Każdy zarzut poniżej ma wskazane źródło w dokumentach sprawy.
- *Wady są weryfikowalne:* 23 zarzuty organu IPPC, błąd „cztery zamiast sześciu budynków” w sentencji RDOŚ, sprzeczne warunki RDOŚ, PPIS i RZGW, przekroczenie normy hałasu w obliczeniach samego inwestora.

== 10 najmocniejszych zarzutów

#zarzut(1, [Opinia Marszałka (IPPC): 23 zarzuty])[
  Opinia wpłynęła 26.11.2026, już po uzgodnieniach RDOŚ, RZGW i PPIS. Raport pomija *BAT 32* (brojlery) i powołuje *BAT 31* (nioski); BAT 28 jest sprzeczny z BAT 31; brak stanowisk pomiarowych. Marszałek wprost ostrzega o *obligatoryjnej odmowie pozwolenia zintegrowanego*.
][Opinia Marszałka z 25.11.2026 (KLSIV.7220.57.2025.KM), s. 2–9]

#zarzut(2, [Sprzeczna sentencja postanowienia RDOŚ])[
  Pkt I.1 obejmuje *sześć* budynków, a pkt III.1 nakazuje wykonać *„cztery budynki inwentarskie”*. Pkt II.28 zakazuje nocnej pracy wentylatorów szczytowych, choć uzasadnienie (s. 9) zakłada ich pracę ciągłą w dzień i w nocy. Słowo „wariant” nie pada ani razu.
][Uzgodnienie RDOŚ z 29.10.2026 (WOOŚ.4221.146.2025.MŁo.10), s. 1, 4, 9]

#zarzut(3, [Sprzeczne warunki organów])[
  Magazynowanie obornika w kurnikach: PPIS zakazuje (s. 7), RDOŚ dopuszcza (pkt II.17), RZGW nakazuje 100% wywozu. Detergenty: RDOŚ zakazuje (pkt II.18), PPIS i raport je przewidują. Odbiór padliny: RDOŚ 24/48 h, PPIS 2/7 dni. Po 3 uzupełnieniach z VII–IX 2026 RZGW nie wydało nowego postanowienia – jest tylko jednozdaniowe pismo.
][Opinia PPIS (06.11.2026); uzgodnienie RZGW (17.07.2026); pismo RZGW (16.10.2026)]

#zarzut(4, [Niekompletna umowa na pomiot i sprzeczność ws. magazynowania])[
  Ferma wytworzy *6 594–8 007 Mg pomiotu rocznie* (198–215 Mg N/rok, czyli 1 163–1 264 ha pól). RZGW zakazało nawożenia pól. Dołączona „umowa przedwstępna” z 25.11.2025 r. (wpisane odręcznie *9 000 Mg/rok*) ma niewypełnione kluczowe pola: *brak okresu obowiązywania, rodzaju nawozu, zawartości azotu i formy rozliczenia*, a inwestor w piśmie z 25.09.2026 r. wbrew zakazowi PPIS upiera się przy awaryjnym trzymaniu obornika w kurnikach.
][Zał. 13 (ZAŁ 12 ZAŁ 13 ZAŁ 17.pdf, s. 3); uzgodnienie RZGW, s. 8; uzupełnienie 25.09.2026]

#zarzut(5, [Hałas: przekroczenie normy w obliczeniach inwestora])[
  W dzień *50,1 dB przy normie 50,0 dB* (dz. 216/3); w nocy zapas tylko 0,7 dB (39,3 vs 40 dB). Moc akustyczną 84 wentylatorów dachowych zaniżono o 11 dB – 73 dB zamiast katalogowych 84 dB (karta Big Dutchman BD 820) – powołując się na „izolacyjność dachu” przy otwartych kominach. Pominięto dz. 116/3, 116/4, osiedle „Osada Modrzewek” z wydanymi WZ oraz nowy dom na dz. 213/5 (poz. bud. nr 173/2024 z 10.04.2024).
][Zał. 18a–d (obliczenia_punkty); zał. 10 (BD 820); raport s. 202; uzupełnienie 25.09.2026; RWDZ GUNB (GBR.6740.135.2024.JA)]

#zarzut(6, [Odory: niepoparta redukcja o 65%])[
  Bez redukcji strefa przekroczeń (>3% czasu) sięga *739 m na północ*, 380 m na wschód i 280 m na południe i zachód – 11 cudzych działek mieszkalnych. Redukcję 65% oparto na karcie preparatu BIOSAN KZ 2000 przeznaczonego do szamb i gnojowicy, bez badań olfaktometrycznych dla kurników. Marszałek wykazał przekroczenia na obiektach wrażliwych nawet przy tej redukcji.
][Uzupełnienie 11.08.2026, s. 12; zał. 16; opinia Marszałka, s. 3, 5]

#zarzut(7, [Pozorny wariant alternatywny])[
  Naruszenie art. 66 ust. 1 pkt 5–7 OOŚ: ta sama lokalizacja i skala (1 884 DJP). W 12 z 13 pozycji Tabeli 30 oddziaływanie jest identyczne, z wklejonym słowem „Gnojowica” z raportu dla chlewni. Jedyna różnica to pogorszenie – zdjęcie kierownicy z 1 z 18 wentylatorów. Brak wariantu mniejszej skali lub z oczyszczaniem powietrza.
][Raport OOŚ, rozdz. 10.3, s. 102–115 (Tabela 30)]

#zarzut(8, [Brak oceny kumulacji, dzielenie przedsięwzięcia])[
  Raport *pomija istniejącą fermę brojlerów w Stanisławowie* (ok. 500 m, dz. 210–213; poz. bud. nr 479/2020 z 01.07.2020, 13 940 m³), *drugi kurnik w Modrzewku* (dz. 191/9, 198/3; poz. bud. nr 451/2023 z 22.09.2023, 1 489 m³), chlewnię na dz. 130 i bydło z ARiMR (14,34–19,90 DJP). Wniosek inwestora nr GBR.6740.810.2019.JA z 30.08.2019 o chlewnię na dz. 214 pozostał *bez rozpatrzenia* – DŚU z 17.05.2018 (231,56 DJP) prawdopodobnie wygasła w 2024 r. (art. 72 ust. 3 OOŚ).
][Raport s. 232; opinia Marszałka pkt 12–18; ARiMR; DŚU 17.05.2018; RWDZ GUNB (479/2020, 451/2023, GBR.6740.810.2019.JA)]

#zarzut(9, [Woda, studnia i ścieki])[
  Obejście progu 10 m³/h (§ 3 ust. 1 pkt 74): studnia ma Qdop = 24 m³/h, a Qeksp zaniżono do 9 m³/h, uśredniając roczne zużycie na 8 640 h. Pad-cooling dla 6 hal: 10 m³/rok. Brak wody przeciwpożarowej (9 m³/h = 2,5 l/s). Zbiorniki na ścieki z mycia (20 m³/halę) 3× za małe wobec 56,75 m³/halę/cykl. 15 000 m³/rok niepodczyszczonej deszczówki do rowu melioracyjnego (JCWP w złym stanie). W projekcie geologicznym wklejka „dolina Wieprza”.
][Zał. 17a, s. 13, 15–16; raport s. 128–139; zał. 12; uzgodnienie RZGW]

#zarzut(10, [Przyroda i braki formalne])[
  OChK Doliny Wolbórki *20 m* od granic inwestycji, otulina SPK 270 m. Inwentaryzacja przyrodnicza (zał. 14) w jeden dzień (Boże Ciało, 19.06.2025), bez badań detektorowych nietoperzy i bez plików SHP. Ponadto: antydatowane oświadczenie z art. 74a (01.06.2024), jednostronicowe streszczenie niespecjalistyczne (art. 66 ust. 1 pkt 18), transport zaniżony 6–7× (ok. 301 zamiast ok. 2 000 ciężarówek/rok, wklejka „przejazd przez stacje”), krąg stron ograniczony do 100 m mimo odorów do 739 m.
][Raport s. 14, 37–42, 154, 235, 240; zał. 14 (s. 12, 35); zał. 4 (Załaczniki do raportu.pdf, s. 19)]

#line(length: 100%, stroke: 0.4pt + rule)

== Prośba i nasz wkład

#grid(
  columns: (1fr, 1fr),
  column-gutter: 16pt,
  [
    #text(weight: "bold", fill: navy)[Prosimy o]
    #v(-2pt)
    + *Przystąpienie na prawach strony* (art. 44 ust. 1 OOŚ) po publikacji obwieszczenia: uwagi, wniosek o rozprawę administracyjną (art. 36 OOŚ), a po wydaniu pozytywnej DŚU – odwołanie do SKO i ew. skarga do WSA.
    + *Weryfikację prawną* uwag i strategii mieszkańców, także na etapie WZ, MPZP lub pozwolenia zintegrowanego.
  ],
  [
    #text(weight: "bold", fill: navy)[Zapewniamy]
    #v(-2pt)
    - Komplet akt: oryginały, transkrypcje OCR, raport z cytatami – od ręki.
    - Dokumentację terenową: studnie, drogi, ferma w Stanisławowie, WZ dla „Osady Modrzewek”.
    - Kontakt z mieszkańcami i ich aktywny udział.
  ],
)

#v(8pt)

#block(width: 100%, fill: tint, stroke: (left: 2.5pt + navy), inset: (x: 10pt, y: 8pt))[
  #text(weight: "bold")[Kontakt:] Paweł Sierszeń, Modrzewek, gm. Wolbórz · tel. +48 607 947 496 · pawelsierszen\@gmail.com \
  #text(fill: muted)[Pełna dokumentacja źródłowa i rozszerzona analiza prawna – w jednym archiwum, na życzenie.]
]
