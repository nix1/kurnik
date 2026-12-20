// ─── Załącznik nr 1: Wyciąg z rejestru RWDZ GUNB ───────────
#let znak = "ZOS.6220.10.2025.MJ"
#let data-pisma = "21 grudnia 2026 r."

#set document(
  title: "Załącznik nr 1 – Wyciąg z rejestru RWDZ GUNB (GBR.6740.810.2019.JA)",
  author: "Paweł Sierszeń",
)

#let szary = luma(85)
#let linia = 0.5pt + luma(150)

#set page(
  paper: "a4",
  margin: (top: 2.3cm, bottom: 2.2cm, x: 2.5cm),
  footer: context {
    set text(size: 9pt, fill: szary)
    [Załącznik nr 1 do pisma z dnia #data-pisma (#znak)]
    h(1fr)
    [Strona #counter(page).display() z #counter(page).final().first()]
  },
)

#set text(font: "Libertinus Serif", size: 11pt, lang: "pl", fill: black)
#set par(justify: true, leading: 0.7em, spacing: 0.95em)

#let mono(t) = box(text(font: "DejaVu Sans Mono", size: 0.85em, t))

#align(right)[
  #text(size: 10pt, fill: szary)[Załącznik nr 1 do pisma z dnia #data-pisma \ Znak sprawy: #mono(znak)]
]

#v(12pt)

#align(center)[
  #set par(justify: false, leading: 0.55em)
  #text(size: 13pt, weight: "bold")[
    WYCIĄG Z PUBLICZNEGO REJESTRU WNIOSKÓW, DECYZJI I ZGŁOSZEŃ \
    W SPRAWACH BUDOWLANYCH (RWDZ GUNB)
  ] \
  #text(size: 10pt, style: "italic")[dotyczący działki nr ewid. 214, obręb 0023 Modrzewek, gmina Wolbórz]
]

#v(12pt)

#block(width: 100%, stroke: (y: linia), inset: (y: 8pt))[
  #set par(justify: false, leading: 0.55em)
  *Źródło danych:* Główny Urząd Nadzoru Budowlanego – publiczna wyszukiwarka RWDZ (#mono("https://wyszukiwarka.gunb.gov.pl/")) oraz zbiorczy rejestr decyzji dla województwa łódzkiego (#mono("https://wyszukiwarka.gunb.gov.pl/pliki_pobranie/wynik_lodzkie.zip")) \
  *Stan rejestru:* 10 grudnia 2026 r., godz. 23:08
]

#v(12pt)

=== 1. Karta wniosku o pozwolenie na budowę dla działki nr 214

#v(4pt)

#table(
  columns: (36%, 64%),
  inset: (x: 8pt, y: 6pt),
  stroke: 0.4pt + luma(160),
  fill: (x, y) => if x == 0 { luma(245) } else { white },
  [*Organ administracji*], [Starosta Powiatu Piotrkowskiego],
  [*Numer wniosku*], [#mono("GBR.6740.810.2019.JA")],
  [*Data wpływu wniosku*], [30 sierpnia 2019 r.],
  [*Wnioskodawca*], [Tomasz Pietras],
  [*Lokalizacja inwestycji*], [dz. nr ewid. 214, obręb #mono("101011_5.0023") Modrzewek, gm. Wolbórz],
  [*Zamierzenie budowlane*], [Budowa dwóch budynków inwentarskich, dwa zewnętrzne zbiorniki na gnojowicę, bateria 4 silosów zbożowych, zbiornik na ścieki],
  [*Parametry*], [kubatura: 7 950 m³, kategoria obiektu: II, projektant: Ewa Katarasińska],
  [*Wezwanie do uzupełnienia*], [12 września 2019 r. (art. 64 § 2 KPA – braków nie uzupełniono)],
  [*Status w rejestrze RWDZ*], [*Bez rozpatrzenia* (Wniosek bez rozpoznania: Tak; brak decyzji)],
)

#v(14pt)

=== 2. Weryfikacja wydanych decyzji o pozwoleniu na budowę (2016–2026)

W zbiorczym rejestrze wydanych decyzji o pozwoleniu na budowę dla gminy Wolbórz (TERYT #mono("101011_5"), obręb #mono("0023") Modrzewek, stan na 10 grudnia 2026 r.) *nie figuruje żadna decyzja o pozwoleniu na budowę* dla inwestycji inwentarskiej na działce nr ewid. 214.

Powyższe dane są powszechnie dostępne i możliwe do bezpośredniego zweryfikowania w wyszukiwarce GUNB pod adresem #mono("https://wyszukiwarka.gunb.gov.pl/") po wpisaniu numeru wniosku #mono("GBR.6740.810.2019.JA") lub identyfikatora działki #mono("101011_5.0023.214").
