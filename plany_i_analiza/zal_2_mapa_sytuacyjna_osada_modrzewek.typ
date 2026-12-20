// ─── Załącznik nr 2: Mapa sytuacyjna: teren przedsięwzięcia i „Osada Modrzewek” ───────────
#let znak = "ZOS.6220.10.2025.MJ"
#let data-pisma = "21 grudnia 2026 r."

#set document(
  title: "Załącznik nr 2 – Mapa sytuacyjna: teren przedsięwzięcia i „Osada Modrzewek”",
  author: "Paweł Sierszeń",
)

#let szary = luma(85)
#let linia = 0.5pt + luma(150)

#set page(
  paper: "a4",
  margin: (top: 1.8cm, bottom: 1.9cm, x: 2.5cm),
  footer: context {
    set text(size: 9pt, fill: szary)
    [Załącznik nr 2 do pisma z dnia #data-pisma (#znak)]
    h(1fr)
    [Strona #counter(page).display() z #counter(page).final().first()]
  },
)

#set text(font: "Libertinus Serif", size: 11pt, lang: "pl", fill: black)
#set par(justify: true, leading: 0.7em, spacing: 0.95em)

#let mono(t) = box(text(font: "DejaVu Sans Mono", size: 0.85em, t))

#align(right)[
  #text(size: 10pt, fill: szary)[Załącznik nr 2 do pisma z dnia #data-pisma \ Znak sprawy: #mono(znak)]
]


#align(center)[
  #set par(justify: false, leading: 0.55em)
  #text(size: 13pt, weight: "bold")[MAPA SYTUACYJNA] \
  #text(size: 10pt, style: "italic")[teren przedsięwzięcia (dz. nr 215 i 216/2) i działki osiedla „Osada Modrzewek”, obręb 0023 Modrzewek]
]

// Geometria z ULDK (EPSG:2180, odsunięta o 561000 / 400000). Skala 1:4000.
#let dane = json("assets/zal_2_geometria_uldk.json")
#let geo = dane.dzialki
#let (x0, x1, y0, y1) = (-262, 338, 536, 1212)
#let m = 0.25mm // 1 m w terenie = 0,25 mm
#let P(p) = ((p.at(0) - x0) * m, (y1 - p.at(1)) * m)
#let ksztalt(pkt, ..a) = place(top + left, polygon(..a, ..pkt.map(P)))
#let napis(x, y, t, w: 30mm, al: center) = {
  let (px, py) = P((x, y))
  place(top + left, dx: if al == center { px - w / 2 } else { px }, dy: py - 3mm,
    box(width: w, height: 6mm, align(al + horizon, t)))
}
#let teren = ("215", "216/2")
#let plan = (
  ("01", "219/2", "221/2"), ("02", "219/3", "221/3"), ("03", "219/4", "221/4"), ("04", "219/5", "221/5"),
  ("05", "219/6", "221/6"), ("06", "219/7", "221/7"), ("07", "219/8", "221/8"),
  ("08", "220/1", "222/1"), ("09", "220/2", "222/2"), ("10", "220/3", "222/3"), ("11", "220/4", "222/5"),
)
#let osada = plan.map(w => (w.at(1), w.at(2))).flatten()
#let odl(n) = str(geo.at(n).d).replace(".", ",") + if calc.fract(geo.at(n).d) == 0 { ",0" }

#let czerwony = rgb("#d00000")
#let niebieski = rgb("#0033a0")
#let l-granica = 0.35pt + black
#let l-teren = 1.5pt + czerwony
#let l-strefa = (paint: czerwony, thickness: 0.9pt, dash: (5pt, 3pt))
#let l-osiedle = (paint: niebieski, thickness: 1.6pt, dash: (8pt, 2.5pt, 1.5pt, 2.5pt))

// położenie numerów, które inaczej wypadałyby na liniach; none = bez numeru
#let gdzie = (
  "213/6": (-110, 1105), "213/4": (20, 1105), "216/3": (25, 760), "216/5": (60, 632), "167": (-180, 640),
  "166": (-205, 735), "224": (249, 1136), "225/1": (245, 770), "225/2": (240, 640), "287": (80, 1190),
  "286": (25, 612), "285": (-230, 900), "218": (130, 840), "228/3": (291, 900), "227/3": (291, 1018), "228/4": (276, 620), "317": none, "208/1": none, "205": none, "206/2": none, "206/1": none,
)

#align(center, box(width: (x1 - x0) * m, height: (y1 - y0) * m, stroke: 0.8pt + black, clip: true, {
  set text(size: 6.5pt, font: "Arial", hyphenate: false)
  set par(justify: false)
  for d in geo.values() { ksztalt(d.p, stroke: l-granica) }

  // siatka współrzędnych co 200 m (PL-1992)
  for x in (-200, 0, 200) {
    for y in (600, 800, 1000, 1200) {
      let (px, py) = P((x, y))
      place(top + left, dx: px - 1.5mm, dy: py, line(length: 3mm, stroke: 0.4pt + luma(90)))
      place(top + left, dx: px, dy: py - 1.5mm, line(length: 3mm, angle: 90deg, stroke: 0.4pt + luma(90)))
    }
  }

  ksztalt(dane.strefa, stroke: l-strefa)
  ksztalt(dane.osiedle, fill: rgb(0, 51, 160, 16), stroke: l-osiedle)
  ksztalt(dane.teren, stroke: l-teren)

  // opisy współrzędnych PL-1992 na ramce (nad liniami, z białym tłem)
  for x in (-200, 0, 200) {
    let (px, _) = P((x, y0))
    place(bottom + left, dx: px - 8mm, dy: -1.2mm, box(width: 16mm, fill: white, inset: 0.8pt, align(center, text(size: 5.2pt, fill: luma(80))[#(561000 + x)])))
  }
  for y in (600, 800, 1000, 1200) {
    let (_, py) = P((x0, y))
    place(top + left, dx: 1mm, dy: py - 2mm, box(fill: white, inset: 0.8pt, text(size: 5.2pt, fill: luma(80))[#(400000 + y)]))
  }

  for (n, d) in geo {
    let poz = gdzie.at(n, default: if "." not in n and d.a > 1200 and d.w > 14 { d.c })
    if n in teren { napis(..d.c, text(size: 10pt, weight: "bold", n)) }
    else if n in osada { napis(..d.c, box(fill: rgb(255, 255, 255, 190), inset: 0.3pt, text(size: if n.starts-with("22") and n.at(2) != "0" { 5.0pt } else { 5.4pt }, n))) }
    else if poz != none { napis(..poz, box(fill: white, inset: 0.6pt, n)) }
  }
  for (nr, a, b) in plan {
    napis(226, geo.at(a).c.at(1), al: left, box(fill: white, inset: 0.8pt, text(fill: niebieski)[*#nr* (#odl(a) m)]))
  }
  place(top + right, dx: -4mm, dy: 8mm, box(fill: white, inset: 2pt, align(center, stack(spacing: 2pt,
    text(size: 9pt, weight: "bold")[N],
    polygon(fill: black, (1.6mm, 0mm), (3.2mm, 8mm), (1.6mm, 6.4mm), (0mm, 8mm))))))
}))

#let znak-linii(s) = box(width: 11mm, baseline: -2.5pt, line(length: 10mm, stroke: s))
#align(center, box(width: (x1 - x0) * m, stroke: 0.8pt + black)[
  #set par(justify: false, leading: 0.55em, spacing: 0.6em)
  #set text(size: 7.5pt, font: "Arial")
  #set align(left)
  #grid(
    columns: (1fr, 0.9fr), inset: 7pt, stroke: (x, y) => if x == 1 { (left: 0.5pt + black) },
    [
      *OZNACZENIA* \
      #znak-linii(l-teren) granica terenu przedsięwzięcia \
      #znak-linii(l-strefa) zasięg 100 m od granic terenu przedsięwzięcia \
      #znak-linii(l-osiedle) granica osiedla „Osada Modrzewek” \
      #znak-linii(l-granica) granica działki ewidencyjnej, np. 218 \
      #box(width: 11mm, text(fill: niebieski)[*09*]) nr działki na planie osiedla (najmniejsza \
      #h(11mm) odległość od granicy terenu przedsięwzięcia)
    ],
    [
      *Skala 1:4000* #text(size: 6.5pt)[(wydruk A4 bez skalowania)]
      #block(above: 5pt, below: 6pt, {
        grid(columns: (50 * m,) * 4, ..range(4).map(i => rect(width: 100%, height: 1.2mm, stroke: 0.4pt, fill: if calc.even(i) { black } else { white })))
        v(3pt, weak: true)
        box(width: 200 * m + 8mm)[0 #h(1fr) 200 m]
      })
      Gmina Wolbórz, obręb 0023 Modrzewek \
      Układ PL-1992 (EPSG:2180), krzyże co 200 m \
      Granice działek: ULDK GUGiK, 20.12.2026 r. \
      Opracowanie własne, poglądowe
    ],
  )
])

#pagebreak()

=== 1. Działki osiedla i ich odległość od terenu przedsięwzięcia

#v(4pt)

#[
#set par(justify: false)
#set text(size: 10pt)
#let etap(t) = table.cell(colspan: 3, fill: luma(245), t)
#let wiersze(a, b) = plan.slice(a, b).map(((nr, d1, d2)) => (
  nr, [#d1 i #d2], [#odl(d1) m],
)).flatten()
#table(
  columns: (auto, 1fr, 1fr),
  align: (x, y) => if x == 1 { left } else { center },
  inset: (x: 7pt, y: 4.5pt),
  stroke: 0.4pt + luma(160),
  fill: (x, y) => if y == 0 { luma(235) } else { white },
  table.header([*Nr na planie*], [*Działki ewidencyjne*], [*Odległość*]),
  etap(align(left)[Etap I – według planu: zabudowa jednorodzinna objęta decyzją o warunkach zabudowy]), ..wiersze(0, 7),
  etap(align(left)[Etap II – oznaczony na planie tak samo jak etap I]), ..wiersze(7, 10),
  etap(align(left)[Etap III – według planu: działka rolna (rekreacja, las, stadnina)]), ..wiersze(10, 11),
)
]

#v(8pt)

Odległość zmierzono między najbliższymi punktami granic działek, a nie od budynków. Dla działki nr 220/2 wynik (#odl("220/2") m) leży na granicy dokładności danych. Działki nr 220/2, 220/3 i 220/4 raport wymienia w wykazie działek w zasięgu 100 m (s.~14).

#v(6pt)

=== 2. Do sprawdzenia w rejestrach Urzędu

+ Czy decyzje o warunkach zabudowy obejmują wszystkie działki nr 01–10, w szczególności położone najbliżej przedsięwzięcia działki nr 08–10 (220/1–220/3 i 222/1–222/3).
+ Jaki rodzaj zabudowy ustalono dla poszczególnych działek.
+ Kiedy wydano te decyzje i czy pozostają w obrocie prawnym.

#v(6pt)

=== 3. Źródła

- *Granice i numery działek:* Usługa Lokalizacji Działek Katastralnych (ULDK), Główny Urząd Geodezji i Kartografii, stan na 20 grudnia 2026 r.; identyfikatory działek #mono("101011_5.0023.[nr]").
- *Układ i przeznaczenie działek osiedla:* plan opublikowany przez pracownię AWWA (załącznik nr 3). Działki ewidencyjne przypisano na podstawie numerów na planie, położenia i powierzchni (dla działek nr 01–10 powierzchnie z ULDK i planu są zgodne w granicach 2–22 m²; dla działki rolnej nr 11 suma powierzchni ewidencyjnych 220/4 i 222/5 w ULDK wynosi 1,0971 ha wobec 0,8150 ha na planie, prawdopodobnie z uwagi na wydzielenie pasa pod projektowaną drogę dojazdową).
- *Wykaz działek w zasięgu 100 m:* raport o oddziaływaniu na środowisko, s. 14.

Opracowanie własne o charakterze poglądowym. Nie jest mapą do celów prawnych ani kopią mapy ewidencyjnej.
