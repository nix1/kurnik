// ─── Załącznik nr 4: Analiza mapy akustycznej (zał. 18c) ───────────
#let znak = "ZOS.6220.10.2025.MJ"
#let data-pisma = "21 grudnia 2026 r."

#set document(
  title: "Załącznik nr 4 – Analiza mapy akustycznej (zał. 18c): ekrany, Lp. 1 i izofona 50 dB",
  author: "Paweł Sierszeń",
)

#let szary = luma(85)
#let linia = 0.5pt + luma(150)
#let czerwony = rgb("#b80000")
#let granat = rgb("#163a70")

#set page(
  paper: "a4",
  margin: (top: 1.7cm, bottom: 1.8cm, x: 2.2cm),
  footer: context {
    set text(size: 9pt, fill: szary)
    [Załącznik nr 4 do pisma z dnia #data-pisma (#znak)]
    h(1fr)
    [Strona #counter(page).display() z #counter(page).final().first()]
  },
)

#set text(font: "Libertinus Serif", size: 10.2pt, lang: "pl", fill: black)
#set par(justify: true, leading: 0.65em, spacing: 0.8em)
#let mono(t) = box(text(font: "DejaVu Sans Mono", size: 0.85em, t))

#align(right)[
  #text(size: 9.5pt, fill: szary)[Załącznik nr 4 do pisma z dnia #data-pisma \ Znak sprawy: #mono(znak)]
]

#align(center)[
  #set par(justify: false, leading: 0.5em)
  #text(size: 12.5pt, weight: "bold")[ANALIZA MAPY AKUSTYCZNEJ (ZAŁ. 18c, WYS. 4 m, PORA DNIA)] \
  #text(size: 9.8pt, style: "italic")[ekrany akustyczne, punkt kontrolny Lp. 1 (50,1 dB) oraz przebieg izofony 50 dB względem „Osady Modrzewek”]
]

#v(4pt)

#let aku = json("assets/zal_4_dane_akustyczne.json")

=== 1. Wycinek oryginalnej mapy z akt sprawy (zał. 18c, wys. 4 m, pora dnia – kumulacja)

#grid(
  columns: (48%, 1fr),
  column-gutter: 10pt,
  align: top,
  box(stroke: 0.7pt + black, image("assets/zal_18c_4m_wycinek.png", width: 100%)),
  [
    #set text(size: 8.9pt)
    #set par(leading: 0.54em, spacing: 0.5em)
    Wycinek bez ingerencji w treść mapy z pliku #text(font: "DejaVu Sans Mono", size: 0.82em)[mapa halasu pora dnia kumulacja modrzewek 4 m.bmp] (zał. 18c do raportu).

    *Co wynika z oryginalnej mapy:*
    - *Ukryty wynik 50,1 dB (zlepki „61” i „49.31”):* w modelu są tylko *32 punkty* i wszystkie wartości mają *jedno* miejsce po przecinku; w narożniku NE dz. 216/3 etykieta *Lp. 6* (`49,3 dB`) przysłoniła początek etykiety oddalonego o 8,3 m *Lp. 1* (`50,1 dB`), zostawiając samą cyfrę „1” – przez co przekroczenie 50,1 dB jest na mapie niewidoczne (zob. zbliżenie niżej).
    - *Czerwona izofona 50 dB* wchodzi bezpośrednio na widoczny już na podkładzie ewidencyjnym inwestora pas wydzielonych działek „Osady Modrzewek” na wschód od hal B-1–B-6.
    - *Brak punktów kontrolnych na działkach osiedla:* *Lp. 25* (44,3 dB) i *Lp. 26* (43,7 dB) leżą na samej górze kadru – za drogą nr 287; *Lp. 20–21* (44,2–44,4 dB) ok. 160 m dalej na wschód.
  ],
)

#v(3pt)

// ─── Zbliżenie porównawcze 1:1 (ta sama skala, ten sam kadr i kolory LEQ 6f) ───
#block(width: 100%, stroke: 0.5pt + luma(165), fill: luma(249), inset: (x: 7pt, y: 5pt), breakable: false)[
  #set par(justify: false)
  #text(size: 8.6pt, weight: "bold")[Porównanie w tej samej skali i kolorystyce (narożnik NE dz. nr 216/3, kadr 120 × 77,5 m)]
  #v(3.5pt)
  #let (lx0, lx1, ly0, ly1) = aku.zoom_bbox
  #let pw = 72.5mm
  #let sc = pw / (lx1 - lx0)
  #let ph = (ly1 - ly0) * sc
  #let Q(p) = ((p.at(0) - lx0) * sc, (ly1 - p.at(1)) * sc)
  #let qpoly(pts, ..a) = place(top + left, polygon(..a, ..pts.map(Q)))
  #let qtxt(x, y, t, w: 30mm, al: center) = {
    let (px, py) = Q((x, y))
    place(top + left, dx: if al == center { px - w / 2 } else { px }, dy: py - 2.6mm,
      box(width: w, height: 5.2mm, align(al + horizon, t)))
  }
  #let etykieta-leq(x, y, nr, val, alarm: false) = {
    let (px, py) = Q((x, y))
    place(top + left, dx: px, dy: py, stack(
      spacing: 0pt,
      box(fill: white, stroke: if alarm { 0.5pt + rgb("#ff0000") } else { 0.3pt + luma(140) }, inset: (x: 2.2pt, y: 1pt),
        text(size: 6pt, font: "Arial", weight: "bold", fill: if alarm { rgb("#cc0000") } else { black })[#nr]),
      box(fill: if alarm { rgb("#ffdede") } else { rgb("#00ff00") }, stroke: if alarm { 0.6pt + rgb("#ff0000") } else { none }, inset: (x: 2.2pt, y: 1.2pt),
        text(size: 6.2pt, font: "Arial", weight: if alarm { "bold" } else { "regular" }, fill: if alarm { rgb("#b80000") } else { black })[#val]),
    ))
  }
  #grid(
    columns: (pw, pw),
    column-gutter: 1fr,
    align: top,
    // Lewy panel: oryginalny wycinek BMP w dokładnie tej samej skali
    align(center, stack(
      spacing: 3pt,
      box(width: pw, height: ph, stroke: 0.6pt + black, clip: true,
        image("assets/zal_18c_4m_zoom_lp1_lp6.png", width: pw, height: ph)),
      text(size: 7.4pt, fill: szary)[*Oryginał z mapy (zał. 18c):* etykieta pkt 6 („49.3”) zakrywa początek pkt 1 („50.1”) → *„61” / „49.31”*],
    )),
    // Prawy panel: odtworzenie wektorowe 1:1 w natywnym układzie LEQ 6f i identycznych kolorach
    align(center, stack(
      spacing: 3pt,
      box(width: pw, height: ph, stroke: 0.6pt + black, fill: white, clip: true, {
        set text(size: 6pt, font: "Arial", hyphenate: false)
        // Delikatna siatka co 20 m w natywnym układzie LEQ
        for gx in (520, 540, 560, 580, 600, 620) {
          let (px, _) = Q((gx, ly0))
          place(top + left, dx: px, line(length: ph, angle: 90deg, stroke: 0.25pt + luma(225)))
        }
        for gy in (400, 420, 440, 460) {
          let (_, py) = Q((lx0, gy))
          place(top + left, dy: py, line(length: pw, stroke: 0.25pt + luma(225)))
        }
        // Hala B-6 (dokładny kolor LEQ: #008080)
        qpoly(aku.hala6_leq, fill: rgb("#008080"), stroke: 0.5pt + black)
        // Źródła punktowe (wentylatory: żółte koła z czerwoną obwódką jak w LEQ)
        for f in aku.fans_leq_zoom {
          let (px, py) = Q(f)
          place(top + left, dx: px - 1.35mm, dy: py - 1.35mm, circle(radius: 1.35mm, fill: rgb("#ffff00"), stroke: 0.65pt + rgb("#ff0000")))
        }
        // Izofony w dokładnych kolorach LEQ: 60 dB (#800000), 55 dB (#0000ff), 50 dB (#ff0000)
        for seg in aku.izo60_leq_zoom {
          place(top + left, line(start: Q(seg.at(0)), end: Q(seg.at(1)), stroke: 0.75pt + rgb("#800000")))
        }
        for seg in aku.izo55_leq_zoom {
          place(top + left, line(start: Q(seg.at(0)), end: Q(seg.at(1)), stroke: 0.95pt + rgb("#0000ff")))
        }
        for seg in aku.izo50_leq_zoom {
          place(top + left, line(start: Q(seg.at(0)), end: Q(seg.at(1)), stroke: 1.25pt + rgb("#ff0000")))
        }
        // Ekrany nr 1 i 2 (kolor niebieski LEQ: #0000ff)
        for e in aku.ekrany {
          if e.nr in (1, 2) {
            qpoly(e.leq, fill: rgb("#0000ff"), stroke: 1.3pt + rgb("#0000ff"))
          }
        }
        // Kropki punktów kontrolnych (białe z czarną obwódką dokładnie jak w LEQ)
        for (x, y) in ((540.3, 429.4), (580.2, 430.7), (588.5, 431.0)) {
          let (px, py) = Q((x, y))
          place(top + left, dx: px - 0.95mm, dy: py - 0.95mm, circle(radius: 0.95mm, fill: white, stroke: 0.7pt + black))
        }
        // Etykiety rozdzielone (bez nakładania!) z liniami odniesienia do dokładnych kropek
        etykieta-leq(531.0, 426.0, [2], [37,9])
        // Lp. 6 przesunięta lekko w lewo-dół z linią odniesienia do kropki (580.2, 430.7)
        place(top + left, line(start: Q((580.2, 430.7)), end: Q((571.5, 421.0)), stroke: 0.45pt + black))
        etykieta-leq(556.0, 421.0, [6], [49,3])
        // Lp. 1 przesunięta lekko w prawo-dół z linią odniesienia do kropki (588.5, 431.0)
        place(top + left, line(start: Q((588.5, 431.0)), end: Q((597.5, 424.5)), stroke: 0.55pt + rgb("#cc0000")))
        etykieta-leq(597.5, 427.5, [1], [50,1], alarm: true)

        // Dyskretne opisy izofon i odległości 8,3 m
        qtxt(580.5, 436.2, box(fill: rgb(255, 255, 255, 225), inset: 0.6pt, text(size: 5.2pt, weight: "bold")[8,3 m]))
        qtxt(628.0, 404.0, box(fill: white, inset: 0.6pt, text(size: 5.5pt, fill: rgb("#ff0000"), weight: "bold")[50 dB]))
        qtxt(616.5, 455.5, box(fill: white, inset: 0.6pt, text(size: 5.5pt, fill: rgb("#0000ff"))[55 dB]))
        qtxt(596.0, 456.5, box(fill: white, inset: 0.6pt, text(size: 5.5pt, fill: rgb("#800000"))[60 dB]))
      }),
      text(size: 7.4pt, fill: szary)[*Rozdzielony układ ze współrzędnych LEQ 6f:* *Lp. 6* = 49,3 dB i *Lp. 1* = *50,1 dB* (odległość 8,3 m)],
    )),
  )
]

#v(4pt)

=== 2. Ekrany akustyczne (wys. 5 m) przy dz. nr 216/3 – zestawienie z akt sprawy

#v(2pt)

#[
#set text(size: 9.0pt)
#set par(justify: false, leading: 0.52em)
#table(
  columns: (24%, 26%, 24%, 26%),
  inset: (x: 5.5pt, y: 3.6pt),
  stroke: 0.4pt + luma(160),
  fill: (x, y) => if y == 0 { luma(238) } else { white },
  table.header([*Dokument*], [*Odcinki i długości*], [*Łączna długość*], [*Położenie / rozbieżność*]),
  [Model akustyczny \ (zał. 18a i 18c, tabela danych)],
  [3 odcinki (wys. 5 m): \ • ekran nr 1: *98,2 m* \ • ekran nr 2: *11,0 m* \ • ekran nr 6: *42,6 m*],
  [*ok. 151,8 m* \ (trzy odcinki)],
  [nr 1: płn. granica dz. 216/3; \ nr 2: odcinek na północ od narożnika NE; \ nr 6: zach. granica dz. 216/3 (styk z 216/2).],
  [Raport główny \ (s. 210)],
  [wymienia ekrany nr 1, 2 i 6, a w wyliczeniu podaje: 15 m (SE), 95–100 m (S) oraz powtórzone 15 m (SE)],
  [125–130 m \ (opis zdublowany)],
  [nie odpowiada długościom nr 2 (11 m) ani nr 6 (42,6 m); brak wskazania granicy zachodniej dz. 216/3.],
  [Postanowienie RDOŚ \ (pkt III.7, s. 5)],
  [2 odcinki (wys. min. 5 m): \ • min. *95 m* (granica S) \ • min. *30 m* (granica SE)],
  [min. *125 m* \ (dwa odcinki)],
  [brak jednoznacznego przyporządkowania dwóch odcinków z warunku do trzech odcinków modelu.],
)
]

#pagebreak()

=== 3. Poglądowe nałożenie izofony 50 dB (zał. 18c, 4 m, dzień) na granice działek ULDK

#let dane-uldk = json("assets/zal_2_geometria_uldk.json")
#let geo = dane-uldk.dzialki

// Zakres w układzie ULDK (EPSG:2180 przesunięty o 561000 / 400000)
#let (x0, x1, y0, y1) = (-180, 410, 620, 1230)
#let m = 0.255mm // szerokość ~150.5 mm, wysokość ~155.5 mm
#let P(p) = ((p.at(0) - x0) * m, (y1 - p.at(1)) * m)
#let ksztalt(pkt, ..a) = place(top + left, polygon(..a, ..pkt.map(P)))
#let napis(x, y, t, w: 32mm, al: center) = {
  let (px, py) = P((x, y))
  place(top + left, dx: if al == center { px - w / 2 } else { px }, dy: py - 3mm,
    box(width: w, height: 6mm, align(al + horizon, t)))
}

#let plan = (
  ("01", "219/2", "221/2"), ("02", "219/3", "221/3"), ("03", "219/4", "221/4"), ("04", "219/5", "221/5"),
  ("05", "219/6", "221/6"), ("06", "219/7", "221/7"), ("07", "219/8", "221/8"),
  ("08", "220/1", "222/1"), ("09", "220/2", "222/2"), ("10", "220/3", "222/3"), ("11", "220/4", "222/5"),
)
#let wyroznione = ("219/8", "220/1", "220/2", "220/3", "222/1", "222/2", "222/3")

#align(center, box(width: (x1 - x0) * m, height: (y1 - y0) * m, stroke: 0.8pt + black, clip: true, {
  set text(size: 6.2pt, font: "Arial", hyphenate: false)
  set par(justify: false)

  // Podświetlenie działek 07-10 przeciętych izofoną 50 dB
  for k in wyroznione {
    ksztalt(geo.at(k).p, fill: rgb(255, 225, 225), stroke: none)
  }

  // Granice wszystkich działek ULDK
  for d in geo.values() { ksztalt(d.p, stroke: 0.3pt + luma(110)) }

  // 6 projektowanych hal B-1..B-6 z modelu LEQ
  for h in aku.hale {
    ksztalt(h.uldk, fill: luma(220), stroke: 0.45pt + luma(80))
  }

  // Teren inwestycji i granica osiedla
  ksztalt(dane-uldk.osiedle, stroke: (paint: granat, thickness: 1.1pt, dash: (6pt, 2.5pt)))
  ksztalt(dane-uldk.teren, stroke: 1.1pt + black)

  // Ekrany akustyczne 1, 2, 6
  for e in aku.ekrany {
    ksztalt(e.uldk, fill: granat, stroke: 1.4pt + granat)
  }

  // Kontur 55 dB (przerywany) i 50 dB (ciągły czerwony) z siatki zał. 18c
  for seg in aku.izo55 {
    place(top + left, line(start: P(seg.at(0)), end: P(seg.at(1)), stroke: (paint: rgb("#8a4b00"), thickness: 0.75pt, dash: (3pt, 2pt))))
  }
  for seg in aku.izo50 {
    place(top + left, line(start: P(seg.at(0)), end: P(seg.at(1)), stroke: 1.45pt + czerwony))
  }

  // Wybrane punkty kontrolne
  let pokaz = (1, 6, 20, 21, 25, 26)
  for pt in aku.punkty {
    if pt.nr in pokaz {
      let (px, py) = P(pt.uldk)
      let kol = if pt.db > 50.0 { czerwony } else { rgb("#146b2e") }
      place(top + left, dx: px - 1.3mm, dy: py - 1.3mm, circle(radius: 1.3mm, fill: kol, stroke: 0.5pt + white))
    }
  }

  // Etykiety kluczowych punktów kontrolnych (bez kolizji)
  napis(95, 780, al: left, box(fill: white, stroke: 0.4pt + czerwony, inset: 1.2pt, text(size: 5.8pt, fill: czerwony, weight: "bold")[Lp. 1: 50,1 dB]))
  napis(45, 755, al: center, box(fill: white, stroke: 0.3pt + luma(120), inset: 1pt, text(size: 5.5pt)[Lp. 6: 49,3]))
  napis(145, 1216, al: center, box(fill: white, stroke: 0.3pt + rgb("#146b2e"), inset: 1pt, text(size: 5.7pt, fill: rgb("#146b2e"))[Lp. 25 (44,3)]))
  napis(238, 1216, al: center, box(fill: white, stroke: 0.3pt + rgb("#146b2e"), inset: 1pt, text(size: 5.7pt, fill: rgb("#146b2e"))[Lp. 26 (43,7)]))
  napis(342, 952, al: center, box(fill: white, stroke: 0.3pt + rgb("#146b2e"), inset: 1pt, text(size: 5.7pt, fill: rgb("#146b2e"))[Lp. 20 (44,2)]))
  napis(342, 878, al: center, box(fill: white, stroke: 0.3pt + rgb("#146b2e"), inset: 1pt, text(size: 5.7pt, fill: rgb("#146b2e"))[Lp. 21 (44,4)]))

  // Etykiety działek inwestycji, 216/3 i ekranów
  napis(-95, 860, box(fill: white, inset: 0.8pt, text(size: 7.5pt, weight: "bold")[215]))
  napis(15, 860, box(fill: white, inset: 0.8pt, text(size: 7.5pt, weight: "bold")[216/2]))
  napis(25, 725, box(fill: white, inset: 0.8pt, text(size: 7pt, weight: "bold")[216/3]))
  napis(-48, 762, box(fill: white, inset: 0.8pt, text(size: 5.5pt, fill: granat, weight: "bold")[E6 (42,6 m)]))
  napis(28, 795, box(fill: white, inset: 0.8pt, text(size: 5.5pt, fill: granat, weight: "bold")[E1 (98,2 m)]))
  napis(102, 804, al: left, box(fill: white, inset: 0.8pt, text(size: 5.5pt, fill: granat, weight: "bold")[E2 (11,0 m)]))

  // Etykieta izofony 50 dB i 55 dB (w wolnym miejscu nad łukiem)
  napis(112, 1074, box(fill: white, inset: 1pt, text(size: 6.8pt, fill: czerwony, weight: "bold")[izofona 50 dB]))
  napis(126, 922, box(fill: white, inset: 0.8pt, text(size: 6pt, fill: rgb("#8a4b00"))[55 dB]))

  // Numery działek Osady Modrzewek po prawej stronie pasa
  for (nr, a, b) in plan {
    let yc = geo.at(a).c.at(1)
    let jest = a in wyroznione
    napis(224, yc, al: left, box(fill: white, inset: 0.6pt, text(size: 5.6pt, fill: if jest { czerwony } else { granat }, weight: if jest { "bold" } else { "regular" })[#nr (#a)]))
  }

  // Strzałka północy
  place(top + right, dx: -3.5mm, dy: 4mm, box(fill: white, inset: 2pt, align(center, stack(spacing: 1.5pt,
    text(size: 8pt, weight: "bold")[N],
    polygon(fill: black, (1.4mm, 0mm), (2.8mm, 6.5mm), (1.4mm, 5.2mm), (0mm, 6.5mm))))))
}))

#let znak-linii(s) = box(width: 9mm, baseline: -2.2pt, line(length: 8mm, stroke: s))
#align(center, box(width: (x1 - x0) * m, stroke: 0.6pt + luma(140), inset: (x: 5pt, y: 4.5pt))[
  #set text(size: 7.2pt, font: "Arial")
  #set par(justify: false, leading: 0.55em)
  #align(center)[
    #box[#znak-linii(1.45pt + czerwony) izofona 50,0 dB (zał. 18c, 4 m, dzień)] #h(7pt)
    #box[#znak-linii((paint: rgb("#8a4b00"), thickness: 0.8pt, dash: (3pt, 2pt))) izofona 55,0 dB] #h(7pt)
    #box[#znak-linii(1.4pt + granat) ekrany E1, E2, E6 (5 m)] \
    #box[#box(width: 4mm, height: 2.5mm, baseline: 0.3mm, fill: rgb(255, 225, 225), stroke: 0.3pt + czerwony) działki 07–10 objęte izofoną > 50 dB (4 m, dzień)]
  ]
])

#v(5pt)

=== 4. Odczyt z siatek obliczeniowych modelu (zał. 18c i 18d) na działkach osiedla

#[
#set text(size: 8.8pt)
#set par(justify: false)
#table(
  columns: (13%, 20%, 29%, 19%, 19%),
  align: (x, y) => if x <= 1 { left } else { center },
  inset: (x: 4.5pt, y: 3.5pt),
  stroke: 0.4pt + luma(165),
  fill: (x, y) => if y == 0 { luma(238) } else if y in (2, 3, 4, 5) { rgb(255, 245, 245) } else { white },
  table.header([*Nr planu*], [*Działki ewid.*], [*4 m, dzień (zał. 18c)*], [*1,5 m, dzień (zał. 18c)*], [*4 m, noc (zał. 18d)*]),
  [06 (Etap I)], [219/7 (i 221/7)], [48,6–50,0 dB], [44,9–46,4 dB], [33,4–34,3 dB],
  [*07 (Etap I)*], [*219/8* (i 221/8)], [*49,5–51,1 dB* (5/9 pkt > 50)], [45,9–47,5 dB], [34,2–35,4 dB],
  [*08 (Etap II)*], [*220/1* / 222/1], [*50,3–52,5* / 49,4–50,7 dB], [46,7–48,9 dB], [34,9–36,9 dB],
  [*09 (Etap II)*], [*220/2* / 222/2], [*51,4–53,0* / 50,3–51,2 dB], [47,8–49,4 dB], [35,6–37,3 dB],
  [*10 (Etap II)*], [*220/3* / 222/3], [*51,1–53,0* / 50,2–51,1 dB], [47,1–49,3 dB], [34,9–36,4 dB],
  [11 (Etap III)], [220/4], [43,3–51,5 dB (9/48 pkt > 50, cz. płn.)], [39,7–47,5 dB], [30,4–35,0 dB],
)
]

#v(3pt)
#text(size: 8.5pt, fill: luma(55))[
  *Uwaga metodyczna i prawna:* Nałożenie wektorowe wykonano przez translację lokalnego układu programu LEQ 6f do układu PL-1992 (ULDK, stan 20.12.2026 r.) na podstawie narożnika dz. nr 216/3 i przebiegu ekranu nr 1 (szacowana dokładność rzędu kilku metrów; zgodność przebiegu izofony z granicami działek potwierdza wprost oryginalny podkład ewidencyjny na wycinku ze str. 1). Zgodnie z art. 115 ustawy – Prawo ochrony środowiska klasyfikacja akustyczna w braku MPZP opiera się na faktycznym zagospodarowaniu terenu; powyższe zestawienie nie przesądza o przekroczeniu norm na działkach obecnie niezabudowanych, lecz wskazuje na potrzebę weryfikacji w kontekście wydanych wcześniej decyzji o warunkach zabudowy dla osiedla.
]
