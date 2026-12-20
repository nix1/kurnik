// ─── Załącznik nr 3: Plan osiedla „Osada Modrzewek” ───────────
#let znak = "ZOS.6220.10.2025.MJ"
#let data-pisma = "21 grudnia 2026 r."

#set document(
  title: "Załącznik nr 3 – Plan osiedla „Osada Modrzewek”",
  author: "Paweł Sierszeń",
)

#let szary = luma(85)
#let linia = 0.5pt + luma(150)

#set page(
  paper: "a4",
  flipped: true,
  margin: (top: 1.6cm, bottom: 1.6cm, x: 2cm),
  footer: context {
    set text(size: 9pt, fill: szary)
    [Załącznik nr 3 do pisma z dnia #data-pisma (#znak)]
    h(1fr)
    [Strona #counter(page).display() z #counter(page).final().first()]
  },
)

#set text(font: "Libertinus Serif", size: 10.5pt, lang: "pl", fill: black)
#set par(justify: true, leading: 0.65em, spacing: 0.85em)

#let mono(t) = box(text(font: "DejaVu Sans Mono", size: 0.85em, t))

#let strzalka-n-prawo = box(stroke: 0.5pt + luma(120), fill: white, inset: (x: 6pt, y: 3.5pt))[
  #set text(size: 8.5pt, font: "Arial")
  #grid(
    columns: (auto, auto),
    column-gutter: 5pt,
    align: horizon,
    [*N*],
    polygon(fill: black, (0mm, 1.4mm), (5.5mm, 1.4mm), (4.3mm, 0mm), (7.5mm, 1.8mm), (4.3mm, 3.6mm), (5.5mm, 2.2mm), (0mm, 2.2mm)),
  )
]

#grid(
  columns: (auto, 1fr, auto),
  align: top,
  strzalka-n-prawo,
  align(center)[
    #set par(justify: false, leading: 0.5em)
    #text(size: 13pt, weight: "bold")[PLAN OSIEDLA „OSADA MODRZEWEK”] \
    #text(size: 9.8pt, style: "italic")[wydruk z materiałów promocyjnych inwestycji (całość planu)]
  ],
  align(right)[
    #text(size: 9.5pt, fill: szary)[Załącznik nr 3 do pisma z dnia #data-pisma \ Znak sprawy: #mono(znak)]
  ],
)

#v(4pt)
#align(center, box(stroke: linia, image("assets/osada_modrzewek_plan.png", width: 100%)))

#v(4pt)
#[
#set text(size: 9.6pt)
#set par(justify: false, leading: 0.58em, spacing: 0.55em)
*Źródło:* AWWA Architektoniczna Pracownia Autorska, #mono("https://www.studioawwa.com/promocja-inwestycji-osada-modrzewek"), stan na 20 grudnia 2026 r.

*Orientacja planu:* północ (*N*) skierowana w prawo – obrót o 90° zgodnie z ruchem wskazówek zegara względem mapy sytuacyjnej w załączniku nr 2 (działki nr 08–10 leżą od strony południowo-zachodniej, najbliżej terenu planowanej fermy).

*Uwaga:* plan oznacza działki nr 01–10 jako objęte decyzją o warunkach zabudowy jednorodzinnej. Opis na tej samej stronie wymienia 7 działek pod budownictwo jednorodzinne, a w drugiej części terenu przewiduje agroturystykę i obiekty dla seniorów. Zakres decyzji dla działek nr 08–10 wymaga więc sprawdzenia w rejestrach Urzędu.
]

#pagebreak()

#grid(
  columns: (auto, 1fr, auto),
  align: top,
  strzalka-n-prawo,
  align(center)[
    #set par(justify: false, leading: 0.5em)
    #text(size: 12.5pt, weight: "bold")[PLAN OSIEDLA „OSADA MODRZEWEK” – POWIĘKSZENIE ETAPU I i II] \
    #text(size: 9.8pt, style: "italic")[działki nr 01–10 z opisem przeznaczenia i powierzchni (wycinek ze str. 1)]
  ],
  align(right)[
    #text(size: 9.5pt, fill: szary)[Załącznik nr 3 (str. 2) \ #mono(znak)]
  ],
)

#v(8pt)
#align(center, box(stroke: linia, image("assets/osada_modrzewek_etap12_zoom.png", width: 98%)))

#v(8pt)
#[
#set text(size: 9.6pt)
#set par(justify: false, leading: 0.6em)
Powiększenie fragmentu planu ze str. 1 obejmującego Etap I (działki nr 01–07, tj. dz. ewid. 219/2–219/8 oraz 221/2–221/8) i Etap II (działki nr 08–10, tj. dz. ewid. 220/1–220/3 oraz 222/1–222/3), z widocznym nadrukiem „DZIAŁKI W STREFIE ZABUDOWY JEDNORODZINNEJ OBJĘTEJ DECYZJĄ O WARUNKACH ZABUDOWY”.
]
