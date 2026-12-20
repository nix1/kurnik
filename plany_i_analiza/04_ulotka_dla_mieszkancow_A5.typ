#set document(
  title: "Informator dla mieszkańców – Planowana ferma drobiu w Modrzewku (ZOS.6220.10.2025.MJ)",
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

#set page(
  paper: "a5",
  margin: (top: 1.2cm, bottom: 1.3cm, x: 1.2cm),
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

#set text(font: ("Helvetica Neue", "Arial"), size: 10.8pt, lang: "pl", fill: ink)
#set par(justify: false, leading: 0.58em, spacing: 0.85em)
#set list(indent: 0pt, body-indent: 5pt, spacing: 0.55em)
#set enum(indent: 0pt, body-indent: 5pt, spacing: 0.55em)

#let section-header(tag, title) = {
  text(size: 7.5pt, fill: accent, weight: "bold", upper(tag))
  v(-4pt)
  text(size: 14pt, weight: "bold", fill: navy, title)
  v(-3pt)
  line(length: 100%, stroke: 1pt + navy)
  v(3pt)
}

#let stat-box(num, label) = block(
  width: 100%,
  height: 1.7cm,
  fill: tint,
  inset: 7pt,
  radius: 2pt,
)[
  #text(size: 15pt, weight: "bold", fill: navy, num)
  #v(-5pt)
  #text(size: 9pt, fill: muted, label)
]

#let callout(color, bg, title, body) = block(
  width: 100%,
  fill: bg,
  stroke: (left: 2.5pt + color),
  inset: (x: 9pt, y: 7pt),
)[
  #text(weight: "bold", fill: color, title)
  #v(-3pt)
  #body
]

#let quote-box(who, txt) = block(
  width: 100%,
  fill: tint,
  stroke: (left: 2pt + navy),
  inset: (x: 9pt, y: 7pt),
)[
  #text(style: "italic")[„#txt”]
  #v(-3pt)
  #text(size: 8pt, fill: muted)[— #who]
]

// ═══════════════════════════════════════════════════════════
// STRONA 1: OKŁADKA
// ═══════════════════════════════════════════════════════════

#block(width: 100%, fill: navy, inset: 13pt, radius: 3pt)[
  #text(fill: rgb("#bfdbfe"), size: 8pt, weight: "bold")[
    INFORMATOR DLA MIESZKAŃCÓW MODRZEWKA I OKOLIC · GRUDZIEŃ 2026
  ]
  #v(1pt)
  #text(fill: white, size: 19pt, weight: "bold")[
    6 kurników przemysłowych w Modrzewku
  ]
  #v(-3pt)
  #text(fill: rgb("#e2e8f0"), size: 11pt)[
    471~000 brojlerów naraz · 3,3 mln ptaków rocznie
  ]
]

#v(4pt)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 7pt,
  row-gutter: 7pt,
  stat-box("1 884 DJP", "prawie 9× ponad próg dużej fermy (210 DJP)"),
  stat-box("do 8 000 t", "pomiotu kurzego rocznie"),
  stat-box("ok. 2 000", "ciężarówek rocznie po wąskich drogach wsi"),
  stat-box("71 740 m³", "wody rocznie z jednej studni"),
  stat-box("ok. 2,5 ha", "dachów i betonu – ok. 3,5 boiska"),
  stat-box("20 m", "do Obszaru Chronionego Krajobrazu Doliny Wolbórki"),
)

#v(4pt)

#callout(green, okbg, "Nie jest za późno")[
  Decyzja środowiskowa *nie została wydana*. Pismem z 10 grudnia 2026 r. Urząd Miejski w Wolborzu potwierdził, że *nie ogłosił jeszcze 30-dniowych konsultacji społecznych* (art. 33 ustawy OOŚ). Mamy czas, żeby się przygotować.
]

#v(2pt)

*Skąd ta ulotka?* \
Mieszkańcy uzyskali z urzędu pełne akta sprawy: 241-stronicowy raport inwestora, uzupełnienia i opinie urzędów. Wynikają z nich błędy i sprzeczności, o których dotąd nikt nie mówił – w tym 23 zarzuty Marszałka Województwa Łódzkiego.

#v(1fr)
#line(length: 100%, stroke: 0.4pt + rule)
#v(-4pt)
#text(size: 8.5pt, fill: muted)[
  W środku: co ma powstać · mapa odorów · hałas i woda · błędy urzędów · co możesz zrobić.
]

// ═══════════════════════════════════════════════════════════
// STRONA 2: CO POWSTAJE I KUMULACJA
// ═══════════════════════════════════════════════════════════
#pagebreak()

#section-header("1. Skala i lokalizacja", "Co ma powstać w Modrzewku?")

Na działkach nr~215 i 216/2, przy drodze i domach, planowana jest ferma:
- *6 hal* po ok.~3~920 m² – razem 2,35 ha pod dachem,
- *471~000 brojlerów* w cyklu, 7 cykli w roku = *3,3 mln ptaków rocznie*,
- 12 silosów, *19 zbiorników LPG* (127~300 l gazu), studnia głębinowa, 18 zbiorników na ścieki, agregat,
- *5-metrowy betonowy mur* przy działce mieszkalnej 216/3.

Wnioskodawcą jest właściciel sąsiedniego gospodarstwa (dz.~214 i 130).

#callout(accent, warnbg, "Czego raport nie liczy")[
  + *Ferma 8 kurników w Stanisławowie*, ok.~500 m dalej – w raporcie i opiniach urzędów nie pada o niej ani słowo.
  + *Chlewnia inwestora na dz.~214* (231,56 DJP, decyzja z 2018 r.) – nigdy niewybudowana, decyzja prawdopodobnie wygasła w 2024 r. Raport twierdzi, że jest „w trakcie realizacji”.
  + *Zwierzęta inwestora na dz.~130* – chlewnia i bydło (14–20 DJP). Pominięcie wytknął Marszałek.
]

*Sąsiedzi i przyroda*
- Działka mieszkalna *216/3 przylega do granicy* fermy, 216/4 jest 71 m dalej. Osiedle „Osada Modrzewek” ma warunki zabudowy wydane przed wnioskiem o kurniki.
- *Obszar Chronionego Krajobrazu Doliny Wolbórki* zaczyna się 20 m od fermy. Przyrodę zbadano tylko w jeden dzień (Boże Ciało, 19.06.2025) – bez kontroli wiosennych, jesiennych i nocnych (nietoperze), choć rzetelne badanie wymaga całego sezonu, by nie pominąć lęgów ptaków, płazów i tras migracji.

// ═══════════════════════════════════════════════════════════
// STRONA 3: ODORY I MAPA INWESTORA
// ═══════════════════════════════════════════════════════════
#pagebreak()

#section-header("2. Odory i powietrze", "Jak daleko będzie czuć fermę?")

#show figure.caption: set align(left)
#figure(
  box(stroke: 0.6pt + rule, radius: 2pt, clip: true)[
    #image("assets/mapa_modrzewek_HD.jpg", height: 10.6cm)
  ],
  supplement: none,
  numbering: none,
  caption: text(size: 7.8pt, fill: muted)[
    Linie z obliczeń inwestora (zał. 3c, bez założonej redukcji 65%) – odsetek godzin w roku z uciążliwym zapachem:
    #text(fill: rgb("#15803d"), weight: "bold")[zielona 3% (próg normy)],
    #text(fill: rgb("#a16207"), weight: "bold")[żółta 5%],
    #text(fill: rgb("#dc2626"), weight: "bold")[czerwona 19%].
    #text(fill: rgb("#1e40af"), weight: "bold")[Niebieskie działki] – strony postępowania (100 m), #text(fill: rgb("#7e22ce"), weight: "bold")[fioletowe] – Osada Modrzewek (dz. 220/2–4 też są w buforze). Podkład: Geoportal.
  ],
)

Bez redukcji uciążliwy zapach sięga *739 m na północ*, 380 m na wschód i 280 m na południe i zachód. Inwestor zakłada, że preparat do ściółki zmniejszy odory o 65%. Jako dowód dołączył kartę *środka do szamb i gnojowicy* (BIOSAN KZ 2000) – bez badań dla kurników.

#callout(navy, tint, "Marszałek Województwa Łódzkiego, 25.11.2026")[
  Dokumenty *nie potwierdzają* redukcji o 65%. Nawet z nią przekroczenia wychodzą przy budynkach wrażliwych. Ferma ma emitować rocznie *37,7 t amoniaku*, 3 t siarkowodoru i 32,4 t pyłu.
]

// ═══════════════════════════════════════════════════════════
// STRONA 4: HAŁAS I CIĘŻARÓWKI
// ═══════════════════════════════════════════════════════════
#pagebreak()

#section-header("3. Hałas i transport", "Hałas ponad normę i ok. 2 000 ciężarówek")

Raport twierdzi, że hałas „nie przekroczy żadnych norm”. Załączone obliczenia (zał. 18a–d) pokazują co innego:

+ *Norma przekroczona w obliczeniach samego inwestora.* Przy działce 216/3 w dzień: 50,1 dB przy normie 50,0 dB. W nocy 39,3 dB przy normie 40 dB.
+ *84 wentylatory dachowe zaniżone o 11 dB.* Karta producenta (Big Dutchman BD 820) podaje 84 dB, w obliczeniach wpisano 73 dB – „przez izolacyjność dachu”, choć to otwarte kominy. Z wartością z karty noc wychodzi wg naszego przeliczenia ok.~49–50 dB, czyli ok.~10 dB ponad normę.
+ *24 wentylatory szczytowe (89 dB) wyłączone w nocy* – także w upalne noce, bez żadnego bilansu cieplnego.
+ *Pominięte domy:* działki 116/3 i 116/4 naprzeciw wentylatorów szczytowych oraz Osada Modrzewek.

#callout(accent, warnbg, "Ciężarówki: w raporcie 6–7 razy mniej")[
  - Raport liczy *ok.~301 kursów rocznie*. Z ilości paszy, ptaków, obornika, gazu i ścieków podanych w tym samym raporcie wychodzi *1~900–2~300* – średnio 5–6 dziennie, w dni wywozu ptaków kilkadziesiąt.
  - Inwestor deklaruje wywóz ptaków tylko w dzień. W praktyce brojlery odławia się nocą, a RDOŚ nocnego transportu nie zakazał.
]

// ═══════════════════════════════════════════════════════════
// STRONA 5: WODA, STUDNIA, ŚCIEKI I OBORNIK
// ═══════════════════════════════════════════════════════════
#pagebreak()

#section-header("4. Woda, ścieki i obornik", "Studnia, rów melioracyjny i 8 000 t pomiotu")

*Studnia: 71~740 m³ wody rocznie*
- Studnia może dać *24 m³/h*. Do dokumentów wpisano pobór *9 m³/h* – tuż pod progiem 10 m³/h, od którego potrzebna jest pełna dokumentacja hydrogeologiczna.
- Te 9 m³/h wyliczono, dzieląc roczne zużycie przez 8~640 godzin – jakby ptaki piły równo całą dobę, także przez 71 dni w roku, gdy hale stoją puste.
- *Nie sprawdzono żadnej studni mieszkańców.* Przy 19 zbiornikach gazu nie zaprojektowano zbiornika przeciwpożarowego.

*Ścieki i deszczówka*
- Zbiorniki na wodę z mycia: 20 m³ na halę. Raport sam wylicza do 56,75 m³ na halę w cyklu – *prawie 3× za mało*.
- *15~000 m³ deszczówki rocznie* z dachów i placów – bez zbiornika i separatora – trafi do rowu melioracyjnego 4 m od hal, w zlewni Moszczanki, która już ma zły stan wód.

#callout(navy, tint, "6 600–8 000 t obornika rocznie")[
  - Wody Polskie *zakazały rozwożenia go na pola* (potrzeba by ok.~1~200 ha).
  - Jedyna „umowa” z biogazownią ma puste kluczowe pola: bez okresu, rodzaju nawozu i rozliczenia.
  - Sanepid zakazał trzymania obornika w kurnikach. Inwestor odmówił rezygnacji z tego pomysłu.
]

// ═══════════════════════════════════════════════════════════
// STRONA 6: BŁĘDY URZĘDÓW I CYTATY Z AKT
// ═══════════════════════════════════════════════════════════
#pagebreak()

#section-header("5. Dokumenty urzędów", "Co urzędy same napisały w tej sprawie")

Protest „bo nie chcemy” nie wystarczy. Liczą się błędy w dokumentach – to one dają podstawę do odmowy decyzji albo jej uchylenia przez SKO i sąd.

#quote-box("Opinia Marszałka Województwa Łódzkiego z 25.11.2026 (KLSIV.7220.57.2025.KM), s. 9", "Niespełnienie wymagań BAT, brak stanowisk pomiarowych lub niedotrzymanie standardów jakości środowiska zobliguje organ do odmowy wydania pozwolenia zintegrowanego.")

- *23 zarzuty Marszałka.* Raport stosuje wymagania UE dla kur niosek (BAT 31) zamiast dla brojlerów (BAT 32). Błędy w masie ptaków, pyłach, kumulacji i hałasie.
- *Sprzeczność w postanowieniu RDOŚ (29.10.2026).* Pkt I.1 mówi o sześciu budynkach, pkt III.1 nakazuje wykonać *„cztery budynki inwentarskie”*.
- *Urzędy sobie przeczą:*
  - obornik w halach – Sanepid zakazuje, RDOŚ pozwala, Wody Polskie każą wywozić całość,
  - padlina – RDOŚ: odbiór w 24/48 h, Sanepid: 2/7 dni,
  - detergenty – RDOŚ zakazuje, Sanepid i raport je przewidują.
- *Wody Polskie nie wydały nowego postanowienia* po trzech dużych uzupełnieniach raportu z lipca–września 2026 r. (w tym po dodaniu studni głębinowej) – ograniczyły się do jednozdaniowego pisma.

// ═══════════════════════════════════════════════════════════
// STRONA 7: PLAN DZIAŁANIA
// ═══════════════════════════════════════════════════════════
#pagebreak()

#section-header("6. Co możesz zrobić", "Plan działania")

#callout(accent, warnbg, "Termin: 30 dni od obwieszczenia")[
  Uwagi trzeba złożyć *w ciągu 30 dni od obwieszczenia Burmistrza* (art. 33 ustawy OOŚ). Urząd musi wtedy odnieść się do każdej z nich w uzasadnieniu decyzji. Obwieszczenia jeszcze nie ma – pilnujmy tablicy i BIP.
]

*Już teraz – zbieramy dowody*
- *Studnie:* kto w promieniu 1 km ma studnię, jak głęboką, czy woda opada.
- *Drogi:* zdjęcia wąskich dróg (dz.~285, 286, 287) i fermy w Stanisławowie.
- *Przyroda:* zdjęcia i nagrania bocianów, żurawi, ptaków drapieżnych, nietoperzy, płazów przy rowie i Wolbórce.
- *Tablica:* co 2–3 dni tablica sołecka i BIP Wolborza – zdjęcie z datą.

*Po obwieszczeniu – składamy pisma*
+ Wspólne i indywidualne *uwagi* – przygotujemy gotowe wzory do podpisu.
+ *Wniosek o rozprawę administracyjną* otwartą dla społeczeństwa (art. 36 OOŚ).
+ Wniosek do Rady Miejskiej o *miejscowy plan* dla Modrzewka – bez planu inwestor potrzebuje jeszcze warunków zabudowy.

Do sprawy zapraszamy też organizację ekologiczną, która może przystąpić jako strona (art. 44 OOŚ).

// ═══════════════════════════════════════════════════════════
// STRONA 8: TYLNA OKŁADKA – STRONY I KONTAKT
// ═══════════════════════════════════════════════════════════
#pagebreak()

#section-header("Właściciele działek", "Masz działkę przy fermie?")

Właściciele działek w promieniu 100 m są *stronami postępowania*: mogą przeglądać akta i odwołać się do SKO.

#block(width: 100%, fill: tint, inset: 9pt, radius: 2pt)[
  *Modrzewek:* 211, 212, 213/4, 213/6, 166, 167, 216/3, 216/4, 216/5, 217, 218, 220/2, 220/3, 220/4, 284, 285, 286 \
  *Golesze Duże:* 131, 132
]

Wystarczy podpis lub proste pełnomocnictwo.

#v(2pt)

#quote-box("Pismo Urzędu Miejskiego w Wolborzu z 10.12.2026 (ZOS.604.5.2026.MJ)", "Tut. urząd informuje, że dla przedmiotowego postępowania nie zostało jeszcze opublikowane obwieszczenie o możliwości składania uwag i wniosków w trybie art. 33 ust. 1 ustawy ooś.")

*Dane do pism:* sygnatura *ZOS.6220.10.2025.MJ* · Burmistrz Wolborza, Pl. Jagiełły 28, 97-320 Wolbórz, Referat Ochrony Środowiska, tel. 44~616-42-41 · dz.~215 i 216/2, obręb 0023 Modrzewek.

#v(1fr)

#block(width: 100%, fill: navy, inset: 11pt, radius: 3pt)[
  #grid(
    columns: (1fr, 2.4cm),
    column-gutter: 10pt,
    align: horizon,
    [
      #text(fill: rgb("#bfdbfe"), size: 8pt, weight: "bold")[INICJATYWA MIESZKAŃCÓW MODRZEWKA I OKOLIC]
      #v(-2pt)
      #text(fill: white, size: 12pt, weight: "bold")[modrzewek.pages.dev]
      #v(-4pt)
      #text(fill: rgb("#e2e8f0"), size: 8.8pt)[
        Pełne akta, mapy odorów i hałasu \
        oraz gotowe wzory pism.
      ]
    ],
    align(center)[
      #box(fill: white, inset: 4pt, radius: 2pt)[
        #image("assets/qr_modrzewek.svg", width: 2.1cm)
      ]
    ],
  )
]
