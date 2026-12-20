// Informator dla mieszkańców – 8 stron A5. Druk: 04_ulotka_dla_mieszkancow_DRUK_A4_broszura.typ (impozycja stron 8-1, 2-7, 6-3, 4-5).
// Zasada: tylko to, co wynika z akt sprawy lub z oznaczonych "naszych wyliczeń"; przy każdej liczbie źródło.
// Kontakt: wyłącznie strona www i kod QR (bez imienia i maila).

#set document(
  title: "Informator dla mieszkańców – ferma kurcząt w Modrzewku (ZOS.6220.10.2025.MJ)",
  author: "Mieszkańcy sołectwa Modrzewek i okolic",
)

#let navy = rgb("#1e3a5f")
#let accent = rgb("#b91c1c")
#let green = rgb("#166534")
#let ink = rgb("#1f2937")
#let muted = rgb("#5b6472")
#let rule = rgb("#cbd5e1")
#let tint = rgb("#f1f5f9")
#let warnbg = rgb("#fef2f2")
#let okbg = rgb("#f0fdf4")
#let amber = rgb("#92400e")
#let amberbg = rgb("#fffbeb")

#set page(
  paper: "a5",
  margin: (top: 1.15cm, bottom: 1.3cm, x: 1.2cm),
  footer: context {
    let p = counter(page).get().first()
    if p > 1 and p < 8 {
      line(length: 100%, stroke: 0.4pt + rule)
      v(-4pt)
      set text(size: 7.5pt, fill: muted)
      [Ferma w Modrzewku · sprawa ZOS.6220.10.2025.MJ]
      h(1fr)
      [#p / 8]
    }
  },
)

#set text(font: ("Helvetica Neue", "Arial"), size: 10.2pt, lang: "pl", fill: ink)
#set par(justify: false, leading: 0.56em, spacing: 0.8em)
#set list(indent: 0pt, body-indent: 5pt, spacing: 0.5em)
#set enum(indent: 0pt, body-indent: 5pt, spacing: 0.5em)

// ─── Elementy ──────────────────────────────────────────────

#let section-header(tag, title) = {
  text(size: 7.5pt, fill: accent, weight: "bold", upper(tag))
  v(-4pt)
  text(size: 15pt, weight: "bold", fill: navy, title)
  v(-3pt)
  line(length: 100%, stroke: 1pt + navy)
  v(2pt)
}

#let stat-box(num, label) = block(
  width: 100%, height: 2.05cm, fill: tint, inset: (x: 8pt, y: 7pt), radius: 2pt,
)[
  #text(size: 15pt, weight: "bold", fill: navy, num)
  #v(-5pt)
  #text(size: 8.3pt, fill: muted, label)
]

#let callout(color, bg, title, body) = block(
  width: 100%, fill: bg, stroke: (left: 2.5pt + color), inset: (x: 9pt, y: 7pt),
)[
  #text(weight: "bold", fill: color, title)
  #v(-3pt)
  #body
]

#let quote-box(who, txt) = block(
  width: 100%, fill: tint, stroke: (left: 2pt + navy), inset: (x: 9pt, y: 7pt),
)[
  #text(style: "italic")[„#txt”]
  #v(-3pt)
  #text(size: 8pt, fill: muted)[— #who]
]

// Źródło pod akapitem
#let src(txt) = text(size: 7.6pt, fill: muted)[Źródło: #txt]

// Znacznik: liczymy sami
#let nasze = text(size: 7.6pt, weight: "bold", fill: amber)[NASZE WYLICZENIE]

// Wiersz „co to znaczy”: pytanie → krótka odpowiedź
#let wiersz(label, body) = grid(
  columns: (2.4cm, 1fr), column-gutter: 8pt,
  text(weight: "bold", fill: navy, label), body,
)

// ═══════════════════════════════════════════════════════════
// STRONA 1: OKŁADKA
// ═══════════════════════════════════════════════════════════

#block(width: 100%, fill: navy, inset: 13pt, radius: 3pt)[
  #text(fill: rgb("#bfdbfe"), size: 8pt, weight: "bold")[
    INFORMATOR DLA MIESZKAŃCÓW MODRZEWKA I OKOLIC · GRUDZIEŃ 2026
  ]
  #v(1pt)
  #text(fill: white, size: 20pt, weight: "bold")[
    Ferma kurcząt w Modrzewku
  ]
  #v(-3pt)
  #text(fill: rgb("#e2e8f0"), size: 11pt)[
    6 hal · do 471~000 kurcząt naraz · 3,3 mln rocznie
  ]
]

#v(3pt)
#text(size: 11.5pt, weight: "bold", fill: navy)[Co to znaczy dla nas i co możemy zrobić?]
#v(1pt)

#grid(
  columns: (1fr, 1fr), column-gutter: 7pt, row-gutter: 7pt,
  stat-box("1 884 DJP", [ok. 9× próg (210 DJP), od którego ocena środowiskowa jest obowiązkowa]),
  stat-box("6,6–8 tys. t", [pomiotu kurzego rocznie; pól nim nawozić nie wolno (RZGW)]),
  stat-box("ok. 2 000", [ciężarówek rocznie – #nasze z danych raportu]),
  stat-box("71 740 m³", [wody rocznie z jednej studni (raport)]),
  stat-box("ok. 2,5 ha", [dachów i utwardzeń – ok. 3,5 boiska]),
  stat-box("ok. 20 m", [do Obszaru Chronionego Krajobrazu Doliny Wolbórki (RDOŚ)]),
)

#v(4pt)

#callout(green, okbg, "Decyzji jeszcze nie ma")[
  Pismem z 10 grudnia 2026 r. Urząd Miejski w Wolborzu potwierdził, że *nie ogłosił jeszcze 30-dniowych konsultacji społecznych* (art. 33 ustawy OOŚ). Mamy czas, żeby się przygotować – i możemy to zrobić spokojnie, bez pośpiechu.
]

#v(3pt)

*Skąd te informacje?* Z akt sprawy udostępnionych przez Urząd: raportu inwestora (241 stron), trzech uzupełnień oraz opinii i uzgodnień urzędów. Przy liczbach podajemy źródło. Gdy liczymy sami, piszemy to wprost.

#v(1fr)
#line(length: 100%, stroke: 0.4pt + rule)
#v(-4pt)
#text(size: 8.5pt, fill: muted)[
  *W środku:* co i gdzie (s. 2) · zapach (3) · hałas i ruch (4) · woda, gaz, obornik (5) · co piszą urzędy (6) · procedura i co robić (7) · jak złożyć uwagę (8)
]

// ═══════════════════════════════════════════════════════════
// STRONA 2: CO I GDZIE
// ═══════════════════════════════════════════════════════════
#pagebreak()

#section-header("1. Skala i sąsiedztwo", "Co ma powstać i jak blisko nas?")

Na działkach nr~215 i 216/2 (obręb Modrzewek) wnioskodawca planuje:
- *6 hal* po ok. 3~920 m² – razem 2,35 ha pod dachem,
- *do 471~000 kurcząt* w jednym turnusie, 7 turnusów w roku, czyli *3,3 mln ptaków rocznie*,
- 12 silosów na paszę, *19 zbiorników gazu LPG* (127~300 l), studnię głębinową, 18 zbiorników na ścieki, agregat prądotwórczy,
- betonowy płot (ekran) o wysokości min. *5 m* przy działce mieszkalnej 216/3.

#src[raport OOŚ s. 48–49; postanowienie RDOŚ z 29.10.2026, pkt III.1 i III.7]

#v(2pt)

*Jak daleko od granicy działek inwestycji?*

// Oś odległości: punkty na skali 0–300 m
#let ax(m) = m / 300 * 6.4cm
#let punkt(m, nazwa, kolor) = grid(
  columns: (4.4cm, 1fr), column-gutter: 4pt, align: horizon,
  text(size: 8.8pt, nazwa),
  box(width: 7.3cm, height: 0.55cm)[
    #place(left + horizon, line(length: 6.4cm, stroke: 0.6pt + rule))
    #place(left + horizon, dx: ax(m) - 2.6pt, circle(radius: 2.6pt, fill: kolor, stroke: none))
    #place(left + horizon, dx: ax(m) + 5pt, box(fill: tint, inset: (x: 2pt, y: 1pt), text(size: 8pt, fill: muted, [#if m == 0 [przylega] else [ok. #m m]])))
  ],
)
#block(width: 100%, fill: tint, inset: (x: 9pt, y: 6pt), radius: 2pt)[
  #punkt(0, [dz. 216/3 (zabudowa mieszkaniowa)], accent)
  #punkt(20, [Obszar Chronionego Krajobrazu], green)
  #punkt(41, [dz. 216/4], accent)
  #punkt(95, [Osada Modrzewek (najbliższe działki)], navy)
  #punkt(270, [otulina Sulejowskiego Parku Krajobr.], green)
]
#v(-2pt)
#src[odległości działek: ULDK (GUGiK), zał. 2 do naszego pisma; OChK i otulina: postanowienie RDOŚ s. 10. Inwestycja leży *poza* OChK, za pasem drogowym.]

#v(3pt)

#callout(navy, tint, "Obok planowane są też inne obiekty inwestora")[
  - *Chlewnia na dz. 214* (231,56 DJP, decyzja środowiskowa z 2018 r.). Raport zakłada, że jest „w trakcie realizacji”. Sam inwestor napisał jednak w uzupełnieniu (wpływ 11.08.2026), że „w najbliższym czasie […] nie widzi perspektyw do postawienia budynków”.
  - *Zwierzęta na dz. 130* – Marszałek wytknął, że raport ich nie uwzględnia.
]

#v(1pt)
*Przyroda.* Inwentaryzację przyrodniczą wykonano w jeden dzień (19.06.2025). Rzetelne rozpoznanie ptaków, nietoperzy i płazów wymaga obserwacji w różnych porach roku – dlatego prosimy o zdjęcia i nagrania (s.~7). #src[zał. 14 do raportu]

// ═══════════════════════════════════════════════════════════
// STRONA 3: ZAPACH
// ═══════════════════════════════════════════════════════════
#pagebreak()

#section-header("2. Zapach", "Jak daleko będzie czuć fermę?")

#show figure.caption: set align(left)
#figure(
  box(stroke: 0.6pt + rule, radius: 2pt, clip: true)[
    #image("assets/mapa_modrzewek_HD.jpg", height: 8.0cm)
  ],
  supplement: none, numbering: none,
  caption: text(size: 7.6pt, fill: muted)[
    Obliczenia inwestora *bez założonej redukcji o 65%* – odsetek godzin w roku z uciążliwym zapachem:
    #text(fill: rgb("#15803d"), weight: "bold")[zielona 3%],
    #text(fill: rgb("#a16207"), weight: "bold")[żółta 5%],
    #text(fill: rgb("#dc2626"), weight: "bold")[czerwona 19%].
    #text(fill: rgb("#1e40af"), weight: "bold")[Niebieskie] działki to wykaz z raportu (zasięg 100 m, s. 14), #text(fill: rgb("#7e22ce"), weight: "bold")[fioletowe] – Osada Modrzewek. Źródło: zał. 3c; podkład: Geoportal.
  ],
)

*Jak to czytać?* Raport przyjmuje, że zapach jest uciążliwy, gdy w ponad *3% godzin w roku* (ok. 260 godzin, ponad 10 pełnych dób) przekracza próg wyczuwalności. Zielona linia to właśnie ten próg.

#wiersz("Bez redukcji")[
  Według samego inwestora zasięg wynosi ok. *380 m na wschód, 280 m na południe i zachód oraz 739 m na północ*. Wymienia on zabudowane działki w tym zasięgu, m.in. 216/3, 216/4, 213/2, 213/5, 213/6, 246/2, 249, 223/2, 223/3, 209, 208/2. #src[uzupełnienie z 11.08.2026, s. 12]
]
#v(1pt)
#wiersz("Z redukcją 65%")[
  Inwestor zakłada, że preparaty biologiczne zmniejszą emisję odorów o 65%. Marszałek napisał, że ta skuteczność jest *niepotwierdzona*, a analizy – „niepełne” – „wskazują na powodowanie odczuwania uciążliwości zapachowych przez obiekty wrażliwe”. #src[opinia Marszałka z 25.11.2026, s. 9]
]
#v(1pt)
#wiersz("Emisje roczne")[
  Wg raportu: *37,7 t amoniaku*, 3,0 t siarkowodoru i 32,4 t pyłu. #src[raport, tab. 46, s. 193]
]

// ═══════════════════════════════════════════════════════════
// STRONA 4: HAŁAS I RUCH
// ═══════════════════════════════════════════════════════════
#pagebreak()

#section-header("3. Hałas i transport", "Hałas przy domach i ruch na drogach")

*Hałas.* Źródłami są m.in. 84 wentylatory dachowe, 24 wentylatory szczytowe, agregat i ruch pojazdów. Dopuszczalny poziom dla zabudowy mieszkaniowej to *50 dB w dzień i 40 dB w nocy*.

#callout(accent, warnbg, "50,1 dB przy normie 50 dB")[
  Raport pisze, że hałas nie przekroczy norm. Jego własne wydruki (zał. 18a, 18c) pokazują jednak *50,1 dB* w dzień przy narożniku działki 216/3 (wysokość 4 m). Na mapach napis przy tym punkcie zlewa się z sąsiednim i jest nieczytelny. #src[zał. 18a i 18c; norma: rozp. MŚ, Dz.U. 2014 poz. 112]
]

#v(2pt)
- *Mur 5 m.* RDOŚ wymaga ekranów na 125 m (95~+~30), a model inwestora zawiera ok. 152 m. Nie wiadomo, który wariant powstanie. #src[RDOŚ pkt III.7; zał. 18a, 18c]
- *Osada Modrzewek.* Warunki zabudowy wydano tam przed wnioskiem o kurniki, ale w obliczeniach nie ma żadnego punktu na jej działkach. Według mapy inwestora (4 m, dzień) linia 50 dB sięga działek 219/8 i 220/1–220/3 – to nasze odczytanie. Osada jeszcze się nie zabudowała, więc pytamy Urząd, jak potraktuje te działki.

#v(2pt)

#text(size: 12.5pt, weight: "bold", fill: navy)[Ciężarówki]
#v(-3pt)
- Z ilości paszy, kurcząt, pomiotu, gazu i ścieków podanych w samym raporcie wychodzi nam *1~850–2~300 przejazdów rocznie*, czyli *5–6 dziennie* średnio, a w dni wywozu kurcząt wielokrotnie więcej. #nasze
- Dojazd prowadzi przez *dz. 285, 286 i 287*. Zbieramy zdjęcia i pomiary: szerokość jezdni, pobocza, mijanki, wyjazdy z posesji.
- Inwestor deklaruje, że wywóz kurcząt odbywa się w dzień. Jeśli widziałeś, jak wygląda odłów na innych fermach w okolicy (pora, hałas, światła) – daj znać.

// ═══════════════════════════════════════════════════════════
// STRONA 5: WODA, GAZ, OBORNIK
// ═══════════════════════════════════════════════════════════
#pagebreak()

#section-header("4. Woda, gaz i obornik", "Studnia, zbiorniki gazu i 8 000 t pomiotu")

*Studnia: 71~740 m³ wody rocznie*
- Projekt określa wydajność dopuszczalną studni na *24 m³/h*, a w dokumentach wpisano pobór *9 m³/h* – tuż pod progiem 10 m³/h. #src[zał. 17a; RDOŚ pkt III.8; rozp. RM, § 3 ust. 1 pkt 73]
- RDOŚ powołuje się na archiwalne otwory z bazy państwowej, oddalone o ponad 1,1 km. *W dokumentach nie ma inwentaryzacji studni mieszkańców* – dlatego robimy ją sami (s.~7).
- Dla zbiorników z gazem potrzeba 10 dm³/s wody do gaszenia, dla hali 15 dm³/s. Studnia dałaby 2,5 dm³/s. #src[rozp. MSWiA, Dz.U. 2009 nr 124 poz. 1030, § 6; raport s. 6]

#v(1pt)
#callout(amber, amberbg, "19 zbiorników gazu – i próg 50 ton")[
  Razem 127~300 l. Przy napełnieniu 70%, które deklaruje inwestor, to *48,65 t* gazu – tuż pod progiem 50 t, od którego obowiązują zaostrzone wymogi bezpieczeństwa (zakład o zwiększonym ryzyku). Nic jednak nie ogranicza napełnienia technicznie, a prawo dopuszcza 85%, czyli *55–59 t*. #src[raport s. 55, 127; uzupełnienie z 27.07.2026, Ad. 3; rozp. Dz.U. 2016 poz. 138]
]

#v(1pt)
*Zlewnia Moszczanki.* Wody Polskie same piszą, że stan wód w tej zlewni jest *zły*, a wśród presji wymieniają nawożenie i depozycję. Ferma ma emitować tam rocznie 37,7 t amoniaku. #src[postanowienie RZGW z 17.07.2026, s. 5; raport, tab. 46]

#v(1pt)
#callout(navy, tint, "6 600–8 000 t pomiotu rocznie – gdzie trafi?")[
  - *Pola:* Wody Polskie zakazały nawożenia nim (pkt I.22). Potrzeba by ok. 1~200 ha.
  - *Inni odbiorcy:* inwestor przyznał, że „obecnie nie ma chętnych na odbiór tego nawozu”.
  - *Biogazownia:* jedyna umowa (25.11.2025) ma wpisane 9~000 t rocznie, ale puste pola: okres, rodzaj nawozu, rozliczenie. Sam inwestor nazywa ją „przedwstępną”.
  - *W kurnikach:* Sanepid uznał takie przechowywanie za „niedopuszczalne”.
]

// ═══════════════════════════════════════════════════════════
// STRONA 6: CO PISZĄ URZĘDY
// ═══════════════════════════════════════════════════════════
#pagebreak()

#section-header("5. Dokumenty urzędów", "Co urzędy same napisały w tej sprawie")

Sprzeciw „bo nie chcemy” nie wystarczy. Liczą się niezgodności w dokumentach – to one dają podstawę do żądania uzupełnień, a w końcu do odmowy lub uchylenia decyzji.

#quote-box("Opinia Marszałka Województwa Łódzkiego z 25.11.2026 (KLSIV.7220.57.2025.KM), s. 9", "…niespełnienie najlepszych dostępnych technik bądź niedotrzymanie standardów jakości środowiska przez instalację, której eksploatacja wymaga uzyskania pozwolenia zintegrowanego, obliguje organ właściwy do udzielenia pozwolenia zintegrowanego do odmowy jego udzielenia")

- *Marszałek wskazał 23 kwestie* do wyjaśnienia, doprecyzowania lub uspójnienia. Wśród nich: w raporcie pominięto opis spełnienia BAT 32 (wymogu dla brojlerów). Marszałek wskazuje też, że decyzja powinna zapewnić miejsca na stanowiska pomiarowe emisji – bez nich nie wyda pozwolenia zintegrowanego.
- *Marszałek wydał opinię 25 listopada*, już po stanowiskach Wód Polskich (lipiec, październik), RDOŚ (29 października) i Sanepidu (6 listopada). Żaden z tych organów nie mógł się do niej odnieść.
- *RDOŚ w jednym postanowieniu (29.10.2026)* uzgodnił sześć budynków (pkt I.1), a potem nakazał wykonać „cztery budynki inwentarskie” (pkt III.1). Pisze też o wentylatorach pracujących tylko w dzień, a w uzasadnieniu zakłada ich pracę dzień i noc.
- *Wody Polskie* po trzech uzupełnieniach raportu odpowiedziały jednym zdaniem (16.10.2026) – bez nowego postanowienia.
- *Urzędy sobie przeczą:* trzymanie obornika w kurnikach – Sanepid zakazuje, RDOŚ dopuszcza awaryjnie.

#v(1pt)
#callout(navy, tint, "Po co nam to wszystko?")[
  Burmistrz nie może wydać decyzji na podstawie dokumentów, które sobie przeczą. Jeśli poprawki trzeba będzie zrobić, najlepiej – zanim ruszą konsultacje. Dlatego mieszkańcy przekazują Urzędowi uporządkowane zestawienie rozbieżności, a *szczegółowe uwagi złożymy w terminie konsultacji*.
]

// ═══════════════════════════════════════════════════════════
// STRONA 7: PROCEDURA I CO ROBIĆ
// ═══════════════════════════════════════════════════════════
#pagebreak()

#section-header("6. Procedura i działania", "Gdzie jesteśmy i co robić")

// Pionowa lista etapów: wykonane / teraz / przed nami
#let etap(stan, tytul, opis) = {
  let kol = if stan == "ok" { navy } else if stan == "teraz" { accent } else { rgb("#94a3b8") }
  grid(
    columns: (0.55cm, 1fr), column-gutter: 5pt, align: top,
    box(width: 0.5cm, height: 0.5cm, inset: 0pt)[
      #circle(radius: 4.5pt, fill: if stan == "ok" { kol } else { white }, stroke: 1.6pt + kol)
    ],
    [
      #text(weight: "bold", fill: if stan == "teraz" { accent } else { ink })[#tytul]
      #h(3pt) #text(size: 8.6pt, fill: muted)[#opis]
    ],
  )
  v(-3pt)
}
#etap("ok", "Wniosek inwestora", "– październik 2025")
#etap("ok", "Raport, uzupełnienia, uzgodnienia i opinie", "– RZGW, RDOŚ, Sanepid, Marszałek (lip.–lis. 2026)")
#etap("teraz", "TERAZ: obwieszczenia jeszcze nie ma", "– Urząd może je ogłosić w każdej chwili")
#etap("dalej", "30 dni na uwagi i wnioski", "– od dnia obwieszczenia; Burmistrz może zwołać rozprawę")
#etap("dalej", "Decyzja środowiskowa", "– musi odnieść się do uwag")
#etap("dalej", "Odwołanie do SKO (14 dni), skarga do sądu", "– strony i organizacje ekologiczne")
#etap("dalej", "Kolejne zezwolenia", "– warunki zabudowy, wodnoprawne, budowlane, zintegrowane (Marszałek)")

#v(4pt)

#callout(accent, warnbg, "Termin: 30 dni od obwieszczenia")[
  Uwagi złożone później pozostawia się bez rozpatrzenia (art. 35 OOŚ). Pilnujemy tablicy i BIP-u.
]

#v(2pt)
*Już teraz – zbieramy fakty*
- *Studnie:* kto w promieniu 500 m od działek 215 i 216/2 ma studnię; jak głęboką, czy woda opada.
- *Drogi:* zdjęcia dz. 285, 286, 287 (szerokość, pobocza, zakręty, wyjazdy).
- *Przyroda:* zdjęcia i nagrania ptaków, nietoperzy, płazów – z datą i miejscem.
- *Tablica:* co 2–3 dni tablica sołecka i BIP – zdjęcie z datą.

*Po obwieszczeniu – składamy pisma*
+ *Uwagi* – wspólne i indywidualne; przygotujemy wzory.
+ *Wniosek o rozprawę administracyjną* otwartą dla społeczeństwa (art. 36).
+ *Wniosek do Rady Miejskiej o miejscowy plan* dla Modrzewka.

// ═══════════════════════════════════════════════════════════
// STRONA 8: TYŁ – JAK ZŁOŻYĆ UWAGĘ, STRONY, KONTAKT
// ═══════════════════════════════════════════════════════════
#pagebreak()

#section-header("7. Twój głos", "Jak złożyć uwagę i kto jest stroną")

*Uwagę może złożyć każdy* (art. 29 OOŚ), nie tylko właściciel działki w pobliżu. Urząd musi ją rozpatrzyć i w uzasadnieniu decyzji napisać, jak ją uwzględnił (art. 37 OOŚ). Najlepiej sprawdzają się uwagi, które:
+ opisują *Twoją konkretną sytuację*: odległość domu, studnię, dojazd, dzieci, pracę w gospodarstwie,
+ dotyczą *jednej sprawy w jednym akapicie* (zapach, hałas, droga, woda),
+ podają *sygnaturę, imię, nazwisko, adres i datę* oraz są podpisane,
+ są *własnymi słowami* – gotowy tekst skopiowany przez wiele osób traci na wadze.

#v(2pt)
*Strona postępowania* (według wykazu z raportu: działki w promieniu 100 m) ma dodatkowo prawo wglądu w akta w każdym czasie, odwołania do SKO i skargi do sądu:

#block(width: 100%, fill: tint, inset: 8pt, radius: 2pt)[
  *Modrzewek:* 211, 212, 213/4, 213/6, 166, 167, 216/3, 216/4, 216/5, 217, 218, 220/2, 220/3, 220/4, 284, 285, 286 \
  *Golesze Duże:* 131, 132
]
#v(-2pt)
#text(size: 8.2pt, fill: muted)[Wystarczy podpis lub proste pełnomocnictwo do wspólnego działania. Nie ma Twojej działki na liście? Uwagę złożysz tak samo.]

#v(2pt)
#quote-box("Pismo Urzędu Miejskiego w Wolborzu z 10.12.2026 (ZOS.604.5.2026.MJ)", "Tut. urząd informuje, że dla przedmiotowego postępowania nie zostało jeszcze opublikowane obwieszczenie o możliwości składania uwag i wniosków w trybie art. 33 ust. 1 ustawy ooś.")

#v(2pt)
*Dane do pism:* sygnatura *ZOS.6220.10.2025.MJ* · Burmistrz Wolborza, Referat Ochrony Środowiska, pl. Jagiełły 28, 97-320 Wolbórz, tel. 44~616-42-41 · dz. 215 i 216/2, obręb 0023 Modrzewek.

#v(1fr)

#block(width: 100%, fill: navy, inset: 11pt, radius: 3pt)[
  #grid(
    columns: (1fr, 2.4cm), column-gutter: 10pt, align: horizon,
    [
      #text(fill: rgb("#bfdbfe"), size: 8pt, weight: "bold")[INICJATYWA MIESZKAŃCÓW MODRZEWKA I OKOLIC]
      #v(-2pt)
      #text(fill: white, size: 12pt, weight: "bold")[modrzewek.pages.dev]
      #v(-4pt)
      #text(fill: rgb("#e2e8f0"), size: 8.8pt)[
        Informacje o przebiegu sprawy, mapy \
        i – po obwieszczeniu – wzory uwag.
      ]
    ],
    align(center)[
      #box(fill: white, inset: 4pt, radius: 2pt)[
        #image("assets/qr_modrzewek.svg", width: 2.1cm)
      ]
    ],
  )
]
