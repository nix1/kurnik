// ─── Dane do uzupełnienia ──────────────────────────────────
#let ade = "AE:PL-21613-13734-TUJIJ-28"
#let data-pisma = "21 grudnia 2026 r."
#let znak = "ZOS.6220.10.2025.MJ"

#set document(
  title: "Pismo do akt sprawy " + znak + " – Burmistrz Wolborza",
  author: "Paweł Sierszeń",
)

// ─── Styl ──────────────────────────────────────────────────
#let szary = luma(85)
#let linia = 0.5pt + luma(150)
#let akcent = rgb("#8b1e1e")
#let granat = rgb("#1e3a5f")
#let tlo-ramki = luma(248)
#let nbsp = "\u{00A0}"

#let D1 = box[D#sub(typographic: false, size: 0.72em)[1]]
#let Da = box[D#sub(typographic: false, size: 0.72em)[a]]
#let z0 = box[z#sub(typographic: false, size: 0.72em)[0]]

#set page(
  paper: "a4",
  margin: (top: 2.35cm, bottom: 2.15cm, x: 2.4cm),
  header-ascent: 35%,
  header: context {
    let nr = here().page()
    if nr > 1 {
      let czesci = heading.where(level: 1)
      let na-stronie = query(czesci).filter(h => h.location().page() == nr)
      let wczesniej = query(czesci).filter(h => h.location().page() < nr)
      let biezaca = if wczesniej.len() > 0 { wczesniej.last() } else { na-stronie.at(0, default: none) }
      if na-stronie.len() > 0 and na-stronie.first().location().position().y < 3.2cm {
        biezaca = na-stronie.first()
      }
      set text(size: 9pt, fill: szary)
      set par(justify: false)
      [Znak sprawy: #znak]
      h(1fr)
      if biezaca != none {
        if biezaca.numbering != none [Część #numbering("I", ..counter(heading).at(biezaca.location()))]
        else { biezaca.body }
      }
      v(-5pt)
      line(length: 100%, stroke: linia)
    }
  },
  footer: context {
    set text(size: 9pt, fill: szary)
    [Paweł Sierszeń, pismo z dnia #data-pisma]
    h(1fr)
    [Strona #counter(page).display() z #counter(page).final().first()]
  },
)

#set text(font: "Libertinus Serif", size: 10.6pt, lang: "pl", fill: black)
#set par(justify: true, leading: 0.73em, spacing: 0.92em)
#set list(indent: 4pt, body-indent: 7pt, spacing: 0.55em, marker: [–])
#set enum(indent: 4pt, body-indent: 7pt, spacing: 0.7em)

#let prawo(tresc) = text(style: "italic", tresc)

#let wzor-id = "\b(W\.)?[A-ZŚŁ]{2,}(\.\d+)+\.\d{4}\.[\p{L}\d]+(\.\d+)?|AE:PL(-[A-Z\d]+)+|RPW/\d+/\d{4}-[A-Z\d]+|\bRW\d{6,}|\bE\d{3}(–E\d{3})?\b"
#show regex(wzor-id): it => box(text(font: "DejaVu Sans Mono", size: 0.83em, it))

#show regex("\b(art|ust|pkt|poz|zał|nr|s|dz|ok|tj|t\.j|Dz\.U|pl|tel|tab|rozdz|ew)\. | (nr|pkt) \d|§ |\b[aiouwzAIOUWZ] "): it => it.text.replace(" ", nbsp)
#show regex("\b\d{1,2} (stycznia|lutego|marca|kwietnia|maja|czerwca|lipca|sierpnia|września|października|listopada|grudnia)\b|\b\d{4} r\."): it => it.text.replace(" ", nbsp)
#show regex("\d+([ \u{00A0}]\d{3})*(,\d+)?(–\d+([ \u{00A0}]\d{3})*(,\d+)?)?[ \u{00A0}](µg/m³|m³/rok|m³/h|dm³/s|m³|m²|(Mg/rok|Mg|dB|ha|DJP|kg|km²|kVA|kW|m|l)\b)|\d+(,\d+)?[a-z]?–\d+(,\d+)?[a-z]?\b"): box

// ─── Nagłówki: I. → I.1. ──────────────────────────────────
#set heading(numbering: (..n) => {
  let n = n.pos()
  if n.len() == 1 { numbering("I.", ..n) }
  else { numbering("I.1.", ..n) }
})

#let numer(it) = if it.numbering != none { counter(heading).display(it.numbering) }

#let naglowek(it, rozmiar, szer, above, below, kreska: false) = block(
  width: 100%, breakable: false, sticky: true, above: above, below: below,
  stroke: if kreska { (bottom: 0.8pt + black) },
  inset: if kreska { (bottom: 4.5pt) } else { 0pt },
)[
  #set par(justify: false, leading: 0.48em)
  #set text(size: rozmiar, weight: "bold", hyphenate: false)
  #if it.numbering == none { it.body } else {
    grid(columns: (szer, 1fr), numer(it), it.body)
  }
]
#show heading.where(level: 1): it => naglowek(it, 12pt, 2.0em, 17pt, 9pt, kreska: true)
#show heading.where(level: 2): it => naglowek(it, 10.7pt, 2.7em, 13pt, 6pt)

// ─── Spis treści ───────────────────────────────────────────
#show outline.entry: it => {
  let h = it.element
  let glowny = it.level == 1
  let nr = if h.numbering != none { numbering(h.numbering, ..counter(heading).at(h.location())) }
  let tytul = if nr == none { grid.cell(colspan: 2, h.body) } else { h.body }
  block(above: if glowny { 6.5pt } else { 4pt }, below: 0pt, link(h.location(), {
    set par(justify: false, leading: 0.42em)
    set text(size: 9.6pt, weight: if glowny { "bold" } else { "regular" }, hyphenate: false)
    grid(
      columns: (2.7em, 1fr, 2em),
      ..(if nr != none { (nr,) }), tytul, align(right + bottom, it.page()),
    )
  }))
}

// ─── Helper do wykresów ────────────────────────────────────
#let ramka-wykresu(tytul, cialo, podpis: none) = block(
  width: 100%, breakable: false, above: 8pt, below: 8pt,
  stroke: 0.45pt + luma(170), fill: tlo-ramki, inset: (x: 9pt, y: 7pt),
)[
  #set par(justify: false)
  #text(size: 8.8pt, weight: "bold", fill: luma(35))[#tytul]
  #v(5pt)
  #cialo
  #if podpis != none {
    v(4pt)
    text(size: 7.7pt, fill: szary)[#podpis]
  }
]

// ─── Nagłówek pisma ────────────────────────────────────────
#align(right)[Modrzewek, #data-pisma]

#v(2pt)

#block[
  #set par(justify: false, leading: 0.52em)
  *Paweł Sierszeń* \
  Modrzewek 53a, 97-320 Wolbórz \
  tel. +48 607 947 496 \
  e-Doręczenia: #ade
]

#pad(left: 55%)[
  #set par(justify: false, leading: 0.52em)
  *Burmistrz Wolborza* \
  Urząd Miejski w Wolborzu \
  pl. Jagiełły 28, 97-320 Wolbórz \
  #text(style: "italic")[Referat Ochrony Środowiska]
]

#v(5pt)

#block(width: 100%, stroke: (y: linia), inset: (y: 7pt))[
  #set par(justify: false, leading: 0.52em)
  #grid(
    columns: (auto, 1fr), column-gutter: 12pt, row-gutter: 6pt,
    [*Znak sprawy:*], [*#znak*],
    [*Dotyczy:*], [decyzji o środowiskowych uwarunkowaniach dla budowy 6 kurników (maksymalna łączna początkowa obsada 471 000 szt. brojlerów, 1 884 DJP) na działkach nr 215 i 216/2, obręb 0023 Modrzewek],
  )
]

#v(7pt)

#align(center)[
  #set par(justify: false, leading: 0.52em)
  #text(size: 13pt, weight: "bold")[
    PISMO DO AKT SPRAWY \
    Zestawienie rozbieżności w materiale dowodowym
  ]
]

#v(5pt)

Szanowny Panie Burmistrzu,

w nawiązaniu do pisma z dnia 10 grudnia 2026 r. (znak: ZOS.604.5.2026.MJ) oraz udostępnienia akt sprawy wraz z załącznikami, jako mieszkaniec Modrzewka przekazuję do akt zwięzłe zestawienie istotnych rozbieżności, które ujawniają się po zestawieniu tekstu głównego raportu z załącznikami obliczeniowymi, archiwalnym raportem chlewni z 2017 r. oraz dotychczasowymi stanowiskami organów.

Pomijam w niniejszym piśmie kwestie wymagające wyjaśnienia, doprecyzowania lub uspójnienia wskazane w obszernej opinii Marszałka Województwa Łódzkiego z dnia 25 listopada 2026 r. (KLSIV.7220.57.2025.KM), skupiając się na rozbieżnościach, do których żaden z organów uzgadniających dotąd się nie odniósł – sama opinia Marszałka wpłynęła bowiem już po stanowiskach RDOŚ, RZGW i PPIS.

Pismo ma charakter wyłącznie dowodowy i nie wymaga odrębnej odpowiedzi; formalne uwagi społeczeństwa (#prawo[art. 37 ustawy OOŚ]) oraz wniosek o rozprawę administracyjną (#prawo[art. 36]) zostaną złożone po publikacji obwieszczenia z #prawo[art. 33 ust. 1]. Numery stron raportu odnoszą się do wersji ujednoliconej z dnia 5 sierpnia 2026 r., a numery stron pozostałych dokumentów – do stron plików znajdujących się w udostępnionych aktach.

#block(above: 11pt, breakable: false)[
  #text(size: 10.5pt, weight: "bold")[Układ pisma]
  #v(-2pt)
  #outline(title: none, depth: 2)
]

#pagebreak()

= Kwestie z zakresu właściwości RDOŚ w Łodzi

== Rozbieżności w postanowieniu RDOŚ z dnia 29 października 2026 r.

Postanowienie uzgadniające RDOŚ (znak: WOOŚ.4221.146.2025.MŁo.10) zawiera wewnętrzne niespójności, które uniemożliwiają jego bezpośrednie przeniesienie do sentencji decyzji środowiskowej:
- w pkt I.1 (s. 1) uzgodniono realizację sześciu budynków inwentarskich, natomiast w pkt III.1 (s. 4) nałożono warunek zaprojektowania i wykonania _„cztery budynki inwentarskie”_,
- w pkt II.28 (s. 4) dopuszczono pracę wentylatorów szczytowych wyłącznie w porze dziennej (zgodnie z raportem, s. 208, i opinią PPIS, s. 7), podczas gdy uzasadnienie na s. 9 zakłada ich działanie ciągłe w porze dnia i nocy,
- w pkt III.7 (s. 5) określono dwa odcinki betonowego płotu o wysokości min. 5 m przy dz. nr 216/3 (min. 95 m na granicy południowej i min. 30 m na południowo-wschodniej, łącznie min. 125 m), podczas gdy model obliczeniowy (zał. 18a i 18c) zawiera trzy odcinki o łącznej długości ok. 152 m: ekran nr 1 (ok. 98,2 m wzdłuż północnej granicy dz. nr 216/3), ekran nr 2 (ok. 11,0 m) oraz ekran nr 6 (ok. 42,6 m wzdłuż zachodniej granicy dz. nr 216/3, na styku z dz. nr 216/2); raport (s. 210) wymienia wprawdzie ekrany nr 1, 2 i 6, ale w wyliczeniu dwukrotnie powtarza 15 m na granicy południowo-wschodniej obok 95–100 m na południowej – nie da się więc jednoznacznie ustalić, który odcinek warunku odpowiada któremu odcinkowi modelu (zestawienie w *załączniku nr 4*),
- w pkt III.8 (s. 5) ustalono zasoby eksploatacyjne studni na Q#sub[e]~=~Q#sub[max]~=~9,0 m³/h (wobec wydajności dopuszczalnej 24,0 m³/h wyznaczonej w projekcie robót geologicznych – zał. 17a), a uzasadnienie na s. 9 zakłada wykonanie zachodniego pasa zieleni izolacyjnej dopiero w razie rezygnacji z budowy sąsiedniej chlewni, bez zapisania tego zastrzeżenia w sentencji (pkt II.30).

Bez uprzedniego sprostowania omyłki w pkt III.1 i wyjaśnienia rozbieżności co do ekranów akustycznych, parametrów studni oraz zachodniego pasa zieleni przeniesienie warunków RDOŚ do decyzji stwarza bezpośrednie ryzyko jej wadliwości.

== Modelowanie powietrza i kumulacji (zał. 19a–19i wobec zał. 15)

Wiarygodność obliczeń rozprzestrzeniania zanieczyszczeń w powietrzu zależy wprost od przyjętego współczynnika szorstkości terenu (#z0), który określa tempo rozpraszania gazów przy ziemi – im wyższe #z0, tym niższe stężenia wylicza model. Zgodnie z #prawo[pkt 2.3 (wzór 2.20) załącznika nr 3 do rozporządzenia MŚ z dnia 26 stycznia 2010 r. (Dz.U. nr 16 poz. 87)] wartość #z0 wyznacza się jako średnią ważoną powierzchnią poszczególnych rodzajów pokrycia terenu w obszarze o promieniu równym pięćdziesięciokrotności wysokości najwyższego emitora (`50 hmax`). Zestawienie aktualnego raportu kurników z własnym raportem chlewni inwestora dla sąsiedniej dz. nr 214 (zał. 15) pokazuje tu zasadniczą niespójność:

#v(2pt)
#block(breakable: false)[
#set text(size: 9.5pt)
#set par(justify: false, leading: 0.52em)
#table(
  columns: (25%, 38.5%, 36.5%),
  inset: (x: 6pt, y: 4.5pt),
  stroke: 0.4pt + luma(165),
  fill: (x, y) => if y == 0 { luma(242) } else { white },
  [*Parametr*], [*Raport kurników / zał. 19h*], [*Raport chlewni 2017 (zał. 15)*],
  [Szorstkość terenu #z0],
  [0,50 m (metoda sektorowa, promień 345 m, założono 25% lasów – s. 146)],
  [0,102 m (ważenie powierzchniowe, krąg 0,7386 km², tj. promień ok. 485 m, 2,8% lasów – plik „zał. 14 – wyliczenia…”, s. 14)],
  [Maksimum godzinowe amoniaku (#D1~=~400 µg/m³)],
  [434,7 µg/m³ poza zakładem, 455,4 µg/m³ na granicy (cała kumulacja – zał. 19h, s. 2)],
  [527,7 µg/m³ dla samej chlewni przy #z0~=~0,102 m (plik „zał. 14 – wyliczenia…”, s. 17) – wartość jeszcze sprzed korekty z 2017 r.#super[1]],
  [Stężenie średnioroczne amoniaku (#Da~–~R~=~45 µg/m³)],
  [32,465 µg/m³ (72,1% #Da~–~R) poza zakładem; 37,658 µg/m³ (83,7% #Da~–~R) na granicy (zał. 19h, s. 2)],
  [brak kumulacji z kurnikami (dla samej chlewni przed korektą: S#sub[a]~+~R~=~18,05 µg/m³ – plik „zał. 14 – wyliczenia…”, s. 17)],
  [Benzo(a)piren (kocioł E173)],
  [godzinowe: 0,01 µg/m³ (83,3% normy #D1~=~0,012 µg/m³), lecz w tab. klasyfikacji zał. 19h widnieje wartość maksymalna S#sub[mm]~=~0,01604 µg/m³ (> #D1); \ średnioroczne: 0,0001–0,0002 µg/m³ wobec dopuszczalnego #Da~–~R~=~0,0009 µg/m³ (przyjęto umowne tło 10% wg s. 188, bez pozycji B(a)P w tab. 41)],
  [godzinowe: 0,01179 µg/m³ (98,3% normy #D1) dla samego kotła przy #z0~=~0,102 m (plik „zał. 14 – wyliczenia…”, s. 17)],
)
]
#v(1pt)
#text(size: 8.6pt, fill: luma(60))[#super[1] W znajdującym się w aktach uzupełnieniu do raportu chlewni (zał. 15, plik „załącznik 14 uzup.pdf”, Ad. 9c) sam inwestor przyznał, że zaniżył emisję z emitora nr 27, i skorygował ją w górę – latem z 2,996 do 4,174 mg/s (+39%), a średniorocznie z 0,473 do 2,126 mg/s (4,5×). Samych wydruków obliczeń po tej korekcie (powołanych tam jako zał. X1–X2) w udostępnionych aktach jednak brak, więc rzeczywiste maksimum z 2017 r. było jeszcze wyższe niż 527,7 µg/m³.]
#v(2pt)

// ─── Wykres 1: paradoks kumulacji – więcej źródeł, niższe stężenie NH3 ───
#ramka-wykresu(
  [Rys. 1. Więcej źródeł emisji, a niższe wyliczone stężenie amoniaku],
  {
    set par(justify: false, leading: 0.5em)
    let maks = 600
    let slupek(val, txt, kol) = box(width: 100%, height: 15pt, {
      place(left + horizon, rect(width: 100%, height: 12pt, fill: luma(236), stroke: none))
      place(left + horizon, rect(width: val / maks * 100%, height: 12pt, fill: kol, stroke: none))
      place(left + top, dx: 400 / maks * 100%, line(length: 15pt, angle: 90deg, stroke: (paint: black, thickness: 0.7pt, dash: (2pt, 1.5pt))))
      place(left + horizon, dx: val / maks * 100% + 4pt, text(size: 9pt, weight: "bold", fill: kol)[#txt])
    })
    let glowa(t) = text(size: 7.4pt, fill: szary)[#t]
    let opis(tytul, pod) = [#text(size: 8.8pt, weight: "bold")[#tytul] \ #text(size: 7.6pt, fill: szary)[#pod]]
    grid(
      columns: (25%, 27%, 1fr),
      column-gutter: 10pt,
      row-gutter: 2pt,
      inset: (y: 4pt),
      align: (left + horizon, left + horizon, left + horizon),
      glowa[Co obliczano], glowa[Przyjęta szorstkość terenu #z0], glowa[Najwyższe stężenie amoniaku w ciągu godziny (µg/m³)],
      grid.hline(stroke: 0.4pt + luma(170)),
      opis[Sama chlewnia][raport z 2017 r. (zał. 15)],
      opis[0,102 m][teren w promieniu 485 m],
      slupek(527.7, [527,7], akcent),
      opis[Chlewnia + 6 kurników][raport z 2026 r. (zał. 19h)],
      opis[0,50 m – prawie 5× większa][teren w promieniu 345 m],
      slupek(434.7, [434,7], granat),
      [], [],
      box(width: 100%, height: 8pt, place(left + top, dx: 400 / maks * 100% - 60pt,
        box(width: 120pt, align(center, text(size: 7.2pt, fill: szary)[400 = wartość odniesienia])))),
    )
    v(3pt)
    text(size: 8.4pt)[*Źródeł emisji przybyło, a wyliczone stężenie spadło o 18%.* Różnicę tłumaczy przyjęta szorstkość: im wyższe #z0, tym niższe stężenia wylicza model.]
  },
  podpis: [Źródła: zał. 15 (plik „zał. 14 – wyliczenia…”, s. 14 i 17; wartość sprzed korekty z 2017 r.), zał. 19h (s. 2; stężenie poza zakładem), raport główny (s. 146). Linia przerywana: wartość odniesienia #D1~=~400 µg/m³.],
)

Poza samą wartością #z0 obliczenia dla powietrza budzą jeszcze cztery wątpliwości:
- *Promień wyznaczania #z0:* zależy od wysokości najwyższego emitora (`50 hmax`). Dla samych kurników jest to 50 × 6,9 m = 345 m (raport, s. 146), ale w wariancie skumulowanym najwyższy jest emitor chlewni E169 o wysokości 9,7 m (zał. 19h), co daje 50 × 9,7 m = 485 m. Mimo to dla kumulacji przyjęto #z0 wyznaczone dla 345 m.
- *Wyniki kumulacji i spójność tabel:* w rozdz. 11.9 raportu głównego (s. 232) brak jest tabeli wyników kumulacji, a część wartości w tab. 43–44 (s. 190–192) różni się o 8–17% od wydruków zał. 19a (s. 2 i 4; m.in. amoniak średnioroczny 18,28 wobec 20,487 µg/m³, PM2,5 odpowiednio 2,913 wobec 3,271 µg/m³).
- *Niewielki zapas do wartości odniesienia:* siarkowodór w zał. 19h (s. 3) osiąga na granicy zakładu 18,76 µg/m³, czyli 93,8% wartości odniesienia (#D1~=~20 µg/m³). Wynik ten uzyskano przy #z0~=~0,50 m, więc już kilkuprocentowy wzrost stężeń po poprawnym wyznaczeniu szorstkości oznaczałby przekroczenie.
- *Odory bez redukcji:* dla wariantu skumulowanego bez nieudokumentowanej 65% redukcji preparatami biologicznymi (por. opinia Marszałka, pkt 11, s. 5) strefa przekroczenia 3% częstości dla stężenia zapachowego 1 ou/m³ sięga ok. 380 m na wschód (uzupełnienie z dnia 29 lipca 2026 r., wpływ 11 sierpnia 2026 r., drugie Ad. 4 lit. b, s. 12; przywołane też w postanowieniu RDOŚ, s. 8) – obejmując w całości teren „Osady Modrzewek” (95–212 m), nieujęty na liście zabudowy na s. 12 tego uzupełnienia.

Skoro sama chlewnia przy wyznaczonym powierzchniowo #z0~=~0,102 m generowała wyższe maksimum amoniaku (527,7 µg/m³) niż cała kumulacja przy #z0~=~0,50 m (434,7 µg/m³), obecny model nie pozwala na weryfikację dotrzymania wartości odniesienia. Kwestia wymaga przeliczenia przy ważonym powierzchniowo #z0 dla promienia 485 m, uzupełnienia rozdz. 11.9 oraz ponownej oceny RDOŚ – łącznie z uwagami Marszałka dotyczącymi warunku II.8 (65% redukcji emisji).

== Hałas – wynik 50,1 dB, punkty kontrolne i „Osada Modrzewek”

Raport główny deklaruje brak przekroczeń dopuszczalnych poziomów hałasu (s. 232), jednak własne wydruki modelu inwestora (zał. 18a i 18c) na wysokości 4 m w punkcie kontrolnym oznaczonym jako Lp. 1 (`X = 588,5 m, Y = 431,0 m`) w porze dnia wykazują 50,1 dB przy dopuszczalnym poziomie 50,0 dB (#prawo[rozporządzenie MŚ z dnia 14 czerwca 2007 r., t.j. Dz.U. 2014 poz. 112]\; na wysokości 1,5 m wynik wynosi 44,3 dB). Na mapach w zał. 18a i 18c (wys. 4 m) etykieta oddalonego o 8,3 m punktu Lp. 6 (`49,3 dB`; `X = 580,2 m, Y = 430,7 m`) przysłania początek etykiety punktu Lp. 1 (`50,1 dB`), zlewając oba opisy w nieczytelny zapis „61” / „49.31” (choć w modelu są tylko 32 punkty kontrolne, a wszystkie wyniki mają jedno miejsce po przecinku) – przez co wartość 50,1 dB jest na samej mapie niewidoczna, a żaden dokument w aktach nie podaje opisu położenia punktów ani układu współrzędnych (*załącznik nr 4*, s. 1).

Niezależnie od tego w piśmie z dnia 25 września 2026 r. (wpływ 1 października 2026 r., Ad. 3, s. 3) inwestor przyznał, że wniosek o budowę kurników złożył już po wydaniu decyzji o warunkach zabudowy dla planowanego osiedla „Osada Modrzewek”. Mimo to na samych działkach osiedla (nr 01–10) nie umieszczono żadnego punktu kontrolnego: najbliższe punkty po stronie północnej (Lp. 25 i 26; 44,3 i 43,7 dB) leżą po drugiej stronie drogi nr 287, ok. 9–16 m na północ od dz. nr 219/1 (ponad 240 m od terenu inwestycji), a punkty Lp. 20–21 (44,2–44,4 dB) znajdują się ok. 160 m dalej na wschód.

Na planie zagospodarowania opublikowanym przez pracownię AWWA (*załącznik nr 3*) jako objęte decyzją o warunkach zabudowy jednorodzinnej oznaczono 10 działek (Etap I: nr 01–07 oraz Etap II: nr 08–10, przy czym opis tekstowy na tej samej stronie wymienia 7 działek pod budownictwo jednorodzinne, a w drugiej części przewiduje agroturystykę i obiekty dla seniorów). Najbliżej fermy leżą działki ewid. nr 220/1 (104,3 m), 220/2 (99,9 m) i 220/3 (95,3 m) – dwie ostatnie sam raport wymienia w wykazie działek w zasięgu 100 m (s. 14; położenie i odległości wszystkich działek zawiera *załącznik nr 2*).

Co istotne, na oryginalnej mapie akustycznej z zał. 18c (wys. 4 m, pora dnia) czerwona izofona 50 dB wchodzi wprost na widoczny już na podkładzie ewidencyjnym pas działek „Osady Modrzewek”. Z odczytu oryginalnej siatki obliczeniowej zał. 18c (*załącznik nr 4*, s. 2) wynika, że wartości powyżej 50,0 dB na wys. 4 m w dzień obejmują nie tylko działki Etapu II – dz. nr 220/1 (do 52,5 dB), dz. nr 220/2 i 220/3 (do 53,0 dB) oraz pas dz. nr 222/1–222/3 (50,7–51,2 dB) – lecz także działkę nr 07 z Etapu I, czyli dz. nr 219/8 (do 51,1 dB). Na wys. 1,5 m w dzień wartości na tych działkach nie przekraczają 49,4 dB, a w porze nocnej na wys. 4 m (zał. 18d) sięgają 37,3 dB. W braku MPZP klasyfikacja akustyczna opiera się wprawdzie na faktycznym zagospodarowaniu terenu (#prawo[art. 115 POŚ]), jednak wobec wydanych wcześniej decyzji o warunkach zabudowy (których zakres i daty Urząd może zweryfikować we własnych rejestrach) pozostawienie terenu osiedla bez punktów kontrolnych czyni ocenę akustyczną niepełną.

W mojej ocenie, do czasu jednoznacznego wskazania położenia punktu Lp. 1, wyjaśnienia wyniku 50,1 dB na wys. 4 m oraz rozważenia uzupełnienia analizy o punkty kontrolne na granicy „Osady Modrzewek” od strony fermy, materiał dowodowy w zakresie hałasu wymaga uzupełnienia.

== Próg zakładu o zwiększonym ryzyku (50 Mg LPG) i woda przeciwpożarowa

Zaliczenie instalacji do zakładu o zwiększonym ryzyku poważnej awarii przemysłowej (próg 50 Mg gazu płynnego – #prawo[tabela 2 poz. 18 załącznika do rozporządzenia MR z dnia 29 stycznia 2016 r., Dz.U. 2016 poz. 138]) nie zależy od deklaracji inwestora co do sposobu tankowania, lecz od maksymalnej ilości substancji mogącej znaleźć się w zbiornikach w dowolnym czasie (#prawo[art. 248 ust. 2 POŚ] oraz #prawo[objaśnienie 3.2] ww. rozporządzenia).

Dla 19 zbiorników LPG po 6 700 l (łącznie 127 300 l) wykazano w raporcie masę 48,654 Mg (s. 55 i 127) wyłącznie przy deklaratywnym założeniu napełniania do 70%. W uzupełnieniu (wpływ 27 lipca 2026 r., w nagłówku omyłkowo data 15 lipca 2025 r., Ad. 3, s. 2) wskazano wprost: _„Gaz będzie napełniany na podstawie wskazań przepływomierza zamontowanego na pojeździe dostawczym. Inwestor będzie tankował do 70% objętości lub mniej.”_ Brak więc jakiegokolwiek technicznego ogranicznika na zbiornikach. Próg 50 Mg zostaje przekroczony już przy 71,9% napełnienia, a prawnie dopuszczalne napełnienie wynosi 85% (#prawo[§ 44 rozporządzenia MRiT z dnia 17 grudnia 2021 r., Dz.U. 2022 poz. 68]), co daje 59,08 Mg dla przyjętej w raporcie gęstości (0,546 kg/dm³) i ok. 55 Mg nawet dla czystego propanu (ok. 0,508 kg/dm³). Dodatkowo w postanowieniu RZGW z dnia 17 lipca 2026 r. (s. 5) nadal figuruje 20 zbiorników, co daje 51,2 Mg (> 50 Mg) nawet przy 70% napełnienia.

// ─── Wykres 2: masa LPG wobec progu ZZR (50 Mg) ───
#ramka-wykresu(
  [Rys. 2. Masa gazu w zbiornikach a próg zakładu o zwiększonym ryzyku (50 Mg)],
  {
    set par(justify: false, leading: 0.5em)
    let maks = 75
    let slupek(val, txt, kol) = box(width: 100%, height: 13pt, {
      place(left + horizon, rect(width: 100%, height: 10pt, fill: luma(236), stroke: none))
      place(left + horizon, rect(width: val / maks * 100%, height: 10pt, fill: kol, stroke: none))
      place(left + top, dx: 50 / maks * 100%, line(length: 13pt, angle: 90deg, stroke: (paint: black, thickness: 0.7pt, dash: (2pt, 1.5pt))))
      place(left + horizon, dx: calc.max(val, 50) / maks * 100% + 4pt, text(size: 8.6pt, weight: "bold", fill: kol)[#txt])
    })
    let glowa(t) = text(size: 7.4pt, fill: szary)[#t]
    let opis(tytul, pod) = [#text(size: 8.6pt, weight: "bold")[#tytul] \ #text(size: 7.6pt, fill: szary)[#pod]]
    grid(
      columns: (44%, 1fr),
      column-gutter: 10pt, row-gutter: 1pt, inset: (y: 3pt),
      align: left + horizon,
      glowa[Liczba zbiorników i stopień napełnienia], glowa[Masa gazu płynnego (Mg)],
      grid.hline(stroke: 0.4pt + luma(170)),
      opis[19 zbiorników, 70%][deklaracja inwestora w raporcie],
      slupek(48.65, [48,65], luma(95)),
      opis[20 zbiorników, 70%][liczba zbiorników z postanowienia RZGW (s. 5)],
      slupek(51.2, [51,2], akcent),
      opis[19 zbiorników, 85%][dopuszczalne napełnienie, czysty propan (ok. 0,508 kg/dm³)],
      slupek(55, [ok. 55], akcent),
      opis[19 zbiorników, 85%][dopuszczalne napełnienie, gęstość z raportu (0,546 kg/dm³)],
      slupek(59.08, [59,08], akcent),
      [],
      box(width: 100%, height: 8pt, place(left + top, dx: 50 / maks * 100% - 75pt,
        box(width: 150pt, align(center, text(size: 7.2pt, fill: szary)[próg 50 Mg = 71,9% dla 19 zbiorników])))),
    )
    v(3pt)
    text(size: 8.4pt)[*Z tych czterech wariantów poniżej progu mieści się tylko deklaracja inwestora.*]
  },
)

W kontekście ryzyka awarii wymaga też uwagi kwestia wody przeciwpożarowej (właściwość PSP / etapu projektu budowlanego): raport (s. 6) wskazuje projektowaną studnię (9 m³/h, tj. 2,5 dm³/s) także jako źródło wody do celów przeciwpożarowych oraz powołuje się na nieprzedłożony w udostępnionych aktach „operat przeciwpożarowy”. Tymczasem wymagana wydajność wynosi 10 dm³/s dla zbiorników z gazami palnymi (#prawo[§ 6 ust. 5 i tabela nr 3 rozporządzenia MSWiA z dnia 24 lipca 2009 r., Dz.U. 2009 nr 124 poz. 1030]) oraz 15 dm³/s dla budynków gospodarki rolnej o strefie pożarowej powyżej 2 000 m² (#prawo[§ 6 ust. 9 pkt 2]\; każdy kurnik ma 3 920 m²), a raport nie przewiduje zbiornika uzupełniającego (#prawo[§ 6 ust. 10 pkt 2]).

// ─── Wykres 3: wydajność studni wobec wymogów ppoż. ───
#ramka-wykresu(
  [Rys. 3. Wydajność studni a wymagana ilość wody do gaszenia pożaru],
  {
    set par(justify: false, leading: 0.5em)
    let maks = 18
    let slupek(val, txt, kol) = box(width: 100%, height: 13pt, {
      place(left + horizon, rect(width: 100%, height: 10pt, fill: luma(236), stroke: none))
      place(left + horizon, rect(width: val / maks * 100%, height: 10pt, fill: kol, stroke: none))
      place(left + horizon, dx: val / maks * 100% + 4pt, text(size: 8.6pt, weight: "bold", fill: kol)[#txt])
    })
    let glowa(t) = text(size: 7.4pt, fill: szary)[#t]
    let opis(tytul, pod) = [#text(size: 8.6pt, weight: "bold")[#tytul] \ #text(size: 7.6pt, fill: szary)[#pod]]
    grid(
      columns: (44%, 1fr),
      column-gutter: 10pt, row-gutter: 1pt, inset: (y: 3pt),
      align: left + horizon,
      glowa[Źródło wody i wymagania], glowa[Wydajność (dm³/s)],
      grid.hline(stroke: 0.4pt + luma(170)),
      opis[Jest: projektowana studnia][9 m³/h (raport, s. 6)],
      slupek(2.5, [2,5], akcent),
      opis[Potrzeba: zbiorniki z gazem][§ 6 ust. 5 i tabela nr 3],
      slupek(10, [10], granat),
      opis[Potrzeba: kurnik o powierzchni 3 920 m²][§ 6 ust. 9 pkt 2],
      slupek(15, [15], granat),
    )
  },
  podpis: [Wymagania: rozporządzenie MSWiA z dnia 24 lipca 2009 r., Dz.U. 2009 nr 124 poz. 1030.],
)

Brak technicznego ograniczenia napełnienia zbiorników poniżej 71,9% podważa przyjętą kwalifikację zakładu z punktu widzenia przepisów o poważnych awariach, a zaopatrzenie w wodę przeciwpożarową wymaga weryfikacji (z ewentualnym udziałem właściwego organu PSP).

= Kwestie z zakresu właściwości RZGW w Warszawie

== Forma stanowiska po uzupełnieniach, studnia i zły stan JCWP

RZGW wydało postanowienie uzgadniające 17 lipca 2026 r. (W.RZŚ.4900.213.2025.KZ.4). Dopiero potem inwestor złożył trzy uzupełnienia raportu:
- pismo z omyłkową datą 15 lipca 2025 r. (wpływ 27 lipca 2026 r., RPW/9108/2026-1N),
- pismo z dnia 29 lipca 2026 r. z tekstem jednolitym (wpływ 11 sierpnia 2026 r., RPW/9696/2026-1P),
- pismo z dnia 25 września 2026 r. (wpływ 1 października 2026 r., RPW/12452/2026-1P).

Burmistrz przekazał te materiały RZGW 21 września (ZOS.6220.10.46.2025.MJ) i 5 października 2026 r. (ZOS.6220.10.52.2025.MJ). RZGW odpowiedziało jednozdaniowym pismem z dnia 16 października 2026 r. (W.RZŚ.4900.213.2025.KZ.6), że uzupełnienia _„były i są znane”_, a zawarte w nich informacje _„nie wymagają zmiany stanowiska”_. Nie uzasadniło tego ani nie wydało nowego postanowienia (#prawo[art. 77 ust. 3 ustawy OOŚ]).

Inaczej postąpił RDOŚ. Pismem z dnia 6 października 2026 r. również podtrzymał wcześniejsze postanowienie (z 17 września), ale po kolejnym wystąpieniu Burmistrza wydał 29 października 2026 r. nowe (s. 6).

*Opinia Marszałka z 23 kwestiami do wyjaśnienia wpłynęła dopiero 26 listopada 2026 r., już po stanowiskach RZGW (17 lipca i 16 października), RDOŚ (29 października) i PPIS (6 listopada).* Żaden z tych organów nie mógł się do niej odnieść, co uzasadnia ponowne wystąpienie do RDOŚ i RZGW.

W postanowieniu RZGW z dnia 17 lipca 2026 r. pozostały ponadto zapisy nieaktualne lub sprzeczne: 20 zbiorników LPG (s. 5) zamiast 19 przyjętych w raporcie (s. 55 i 127) oraz w postanowieniu RDOŚ (pkt I.6 i III.3), sześć zbiorników na ścieki bytowe (pkt I.15 i s. 5) wobec dwóch w uzasadnieniu (s. 7) oraz agregat do 100 kW (s. 5) wobec 60 kVA / 48 kW w postanowieniu RDOŚ (pkt II.26).

Ponownej weryfikacji organu wodnego wymagają ponadto dwie kwestie merytoryczne:
- *Zdolność poboru studni:* projekt robót geologicznych (zał. 17a, s. 11–12 projektu / s. 15–16 pliku zbiorczego) wyznacza wydajność dopuszczalną studni na 24,0 m³/h przy deklarowanym poborze 9,0 m³/h (pkt I.12 RZGW), podczas gdy #prawo[§ 3 ust. 1 pkt 73 rozporządzenia RM z dnia 10 września 2019 r. (Dz.U. 2019 poz. 1839)] odnosi próg 10 m³/h do „zdolności poboru” urządzenia. Dodatkowo w kontekście rozważań RDOŚ co do #prawo[§ 3 ust. 1 pkt 73 i 74] (postanowienie z 29 października 2026 r., s. 5) przywołana z zał. 17a (s. 6 projektu / s. 10 pliku zbiorczego) odległość „ponad 1,1 km” odnosi się do archiwalnych otworów z bazy Państwowej Służby Hydrogeologicznej (CBDH) i nie przesądza o braku innych ujęć w promieniu 500 m.
- *Zły stan JCWP Moszczanka Właściwa:* teren inwestycji leży w zlewni jednolitej części wód powierzchniowych (JCWP) RW200010254649, której stan ogólny samo RZGW określa w postanowieniu jako zły, a osiągnięcie celów środowiskowych jako zagrożone; wśród wskaźników decydujących o stanie ekologicznym wymienia azot ogólny i amonowy, a wśród presji – nawożenie i depozycję (s. 5; tak samo raport, s. 29 i 140). W tej zlewni planuje się roczną emisję amoniaku 37,7 Mg/rok z kurników (raport, tab. 46, s. 193), a łącznie z chlewnią 50,5 Mg/rok (zał. 19h). RZGW stwierdziło wprawdzie, że inwestycja nie wpłynie negatywnie na cele środowiskowe (s. 8), lecz bez odniesienia się do emisji amoniaku i jego depozycji w zlewni. Ewentualne zagrożenie tych celów wymagałoby spełnienia przesłanek z #prawo[art. 68 pkt 1, 3 i 4 Prawa wodnego], w tym nadrzędnego interesu publicznego, w zw. z #prawo[art. 81 ust. 3 ustawy OOŚ].

== Gospodarka pomiotem (6 594–8 007 Mg/rok) i braki umowy (zał. 13)

Według raportu (s. 141–142) ferma wytworzy od 6 594 do 8 007 Mg obornika rocznie, zależnie od przyjętego wskaźnika. Cały ma trafiać do biogazowni, a akta nie wskazują żadnej pewnej drogi zastępczej:
- *Pola:* RZGW zakazało nawożenia obornikiem (pkt I.22).
- *Inni odbiorcy:* mimo wezwań RZGW inwestor nie przedstawił zapewnień innych rolników, tłumacząc, że _„obecnie nie ma chętnych na odbiór tego nawozu”_ (postanowienie RZGW, s. 8).
- *Przechowanie w kurnikach:* RDOŚ dopuścił je awaryjnie (pkt II.17), a RZGW zakazało magazynowania tylko poza budynkami (pkt I.23). Inwestor bronił tego rozwiązania 25 września (Ad. 1, s. 1–2), lecz 6 listopada 2026 r. PPIS uznał je za _„niedopuszczalne”_ (uzasadnienie opinii ON-ZNS.90281.23.2026, s. 7).

Wszystko zależy więc od jednego dokumentu: „Umowy zbycia nawozu naturalnego” z dnia 25 listopada 2025 r. (zał. 13). Wpisano w niej 9 000 Mg/rok, ale puste pozostały okres obowiązywania, rodzaj nawozu i forma rozliczenia (pkt 4), a w miejscu zawartości azotu jest kreska. Sam inwestor nazywa ją umową „przedwstępną” (uzupełnienie z dnia 29 lipca 2026 r., Ad. 7).

Umowa nie potwierdza więc wiążąco odbioru obornika. Razem ze zmianami akt po 17 lipca 2026 r. uzasadnia to nowe postanowienie RZGW, obejmujące także zdolność poboru studni i wpływ na cele JCWP.

= Status chlewni na dz. nr 214 i obiektów na dz. nr 130

Analiza skumulowana w raporcie opiera się na założeniu, że sąsiednia chlewnia inwestora na dz. nr 214 (decyzja środowiskowa z dnia 17 maja 2018 r., znak: RB.6220.6.19.2017.MJ) jest „w trakcie realizacji” (raport, s. 198). Tymczasem w uzupełnieniu z dnia 29 lipca 2026 r. (wpływ 11 sierpnia 2026 r., Ad. 8, s. 4) sam inwestor oświadczył, że _„w najbliższym czasie […] nie widzi perspektyw do postawienia budynków”_ chlewni i dopiero wystąpił o warunki zabudowy. Potwierdzają to dane z publicznego rejestru RWDZ GUNB (*załącznik nr 1*): wniosek o pozwolenie na budowę (GBR.6740.810.2019.JA z dnia 30 sierpnia 2019 r.) pozostawiono bez rozpatrzenia, a pozwolenie na budowę dla tej działki w rejestrze nie figuruje.

Kwestia aktualności decyzji środowiskowej z 2018 r. (upływ 6-letniego terminu z #prawo[art. 72 ust. 3 ustawy OOŚ], liczonego od daty jej ostateczności – której na skanie w aktach brak – wobec braku informacji o postanowieniu z #prawo[art. 72 ust. 4–4a]) oraz dat wydania decyzji WZ dla „Osady Modrzewek” wymaga weryfikacji w rejestrach własnych Urzędu i wiążącego ujednolicenia założeń: w razie odstąpienia od realizacji chlewni zachodni pas zieleni wymaga wpisania wprost do sentencji decyzji (zamiast uzasadnienia RDOŚ, s. 9), natomiast przy pozostawieniu chlewni w kumulacji niezbędne jest rzetelne przeliczenie emisji (#z0 dla promienia 485 m) oraz wyjaśnienie pominiętego chowu na dz. nr 130 (opinia Marszałka, pkt 11 i 18).

#heading(numbering: none)[Zestawienie rozbieżności w materiale dowodowym]

#block(breakable: false)[
#set text(size: 8.2pt)
#set par(justify: false, leading: 0.46em)
#table(
  columns: (6.5%, 35.5%, 34%, 24%),
  inset: (x: 4.5pt, y: 3.1pt),
  stroke: 0.4pt + luma(165),
  fill: (x, y) => if y == 0 { luma(240) } else { white },
  table.header([*Pkt*], [*Rozbieżność / brak w aktach*], [*Dokumenty źródłowe*], [*Zakres właściwości*]),
  [*I.1*], [„4” zamiast 6 budynków; wentylatory w nocy; 2 odcinki ekranów (125 m) vs 3 w modelu (152 m); studnia 9 vs 24 m³/h; pas zachodni bez warunku w sentencji], [post. RDOŚ (pkt I.1, II.28, II.30, III.1, III.7, III.8, s. 9); raport s. 210; zał. 18a/18c; zał. 4], [RDOŚ w Łodzi (sprostowanie / ponowne uzgodnienie)],
  [*I.2*], [#z0~=~0,50 m (r = 345 m) vs 0,102 m (r = 485 m); brak ważenia z pkt 2.3 (wzór 2.20); 527,7 > 434,7 µg/m³ NH#sub[3] (sprzed korekty +39%); B(a)P S#sub[mm] > #D1\; brak tab. w rozdz. 11.9], [raport s. 146, 188–192, 232; zał. 19a, 19h; zał. 15 („zał. 14”, s. 14, 17 i „uzup.” Ad. 9c)], [Inwestor → RDOŚ w Łodzi (z opinią Marszałka)],
  [*I.3*], [Lp. 1: 50,1 > 50,0 dB (4 m, dzień); nieczytelne „49.31”; 0 pkt kontrolnych na „Osadzie Modrzewek”; izofona 50 dB na dz. 07–10 (219/8, 220/1–3)], [zał. 18a, 18c, 18d; pismo z 25.09.2026 (Ad. 3); zał. 2, zał. 3, zał. 4], [Inwestor → RDOŚ; rejestry WZ Urzędu],
  [*I.4*], [LPG: deklaracja 70% bez blokady technicznej (próg ZZR 50 Mg przy 71,9%; przy 85%: 55–59 Mg; 20 zb. u RZGW: 51,2 Mg); woda ppoż. 2,5 vs 10–15 dm³/s], [raport s. 6, 55, 127; uzup. wpływ 27.07.2026 (Ad. 3); post. RZGW s. 5], [Inwestor → RDOŚ; ew. organ PSP (woda ppoż.)],
  [*II.1*], [1-zdaniowe pismo RZGW zamiast postanowienia; nieaktualne dane z 17.07 (20 LPG, 6/2 zb., 100 kW); studnia 24 m³/h (pkt 73/74); zły stan JCWP Moszczanka], [post. RZGW (17.07) i pismo (16.10); zał. 17a; raport s. 29, 140, 193; zał. 19h], [RZGW w Warszawie (nowe postanowienie)],
  [*II.2*], [Umowa na 9 000 Mg/rok (zał. 13) bez okresu, rodzaju nawozu, azotu i rozliczenia; zakaz składowania w halach w uzasadnieniu PPIS (s. 7)], [zał. 13; opinia PPIS (s. 7); post. RZGW (pkt I.22–23, s. 8); post. RDOŚ (pkt II.17)], [Inwestor → RZGW w Warszawie / RDOŚ],
  [*III*], [Chlewnia dz. 214: brak pozwolenia w RWDZ (wniosek bez rozpatrzenia), oświadczenie inwestora (Ad. 8); termin art. 72 ust. 3 OOŚ; pominięta dz. 130], [zał. 1 (RWDZ GUNB); DŚU 2018; uzup. wpływ 11.08.2026 (Ad. 8); opinia Marszałka (pkt 11, 18)], [Rejestry Urzędu → Inwestor / RDOŚ],
)
]

#pagebreak()

#heading(numbering: none)[Podsumowanie]

Wnoszę o włączenie niniejszego pisma wraz z załącznikami do akt sprawy ZOS.6220.10.2025.MJ (#prawo[art. 75 § 1 i art. 77 § 1 KPA]) oraz o rozważenie – przed publikacją obwieszczenia z #prawo[art. 33 ust. 1 ustawy OOŚ] – wyjaśnienia wskazanych wyżej rozbieżności z udziałem inwestora, sprostowania omyłki w postanowieniu RDOŚ z dnia 29 października 2026 r. oraz ponownego wystąpienia o uzgodnienie do RDOŚ w Łodzi i RZGW w Warszawie (w tym z uwzględnieniem opinii Marszałka z dnia 25 listopada 2026 r.).

Ponieważ moja nieruchomość leży poza wyznaczonym w sprawie buforem 100 m, formalne uwagi merytoryczne (wymagające odniesienia w uzasadnieniu decyzji zgodnie z #prawo[art. 37 ustawy OOŚ]) oraz wniosek o przeprowadzenie rozprawy administracyjnej otwartej dla społeczeństwa (#prawo[art. 36 ustawy OOŚ]) złożę w ustawowym 30-dniowym terminie po publikacji obwieszczenia z #prawo[art. 33 ust. 1 ustawy OOŚ].

#heading(numbering: none)[Załączniki]
#block(breakable: false)[
  1. Wyciąg z publicznego Rejestru Wniosków, Decyzji i Zgłoszeń GUNB dla wniosku GBR.6740.810.2019.JA (dz. nr 214, obręb 0023 Modrzewek).
  2. Mapa sytuacyjna terenu przedsięwzięcia i działek osiedla „Osada Modrzewek” z tabelą odległości.
  3. Plan osiedla „Osada Modrzewek” – wydruk ze strony studioawwa.com (całość i powiększenie).
  4. Analiza mapy akustycznej (zał. 18c, wys. 4 m, pora dnia): wycinek oryginału, zestawienie ekranów oraz poglądowe nałożenie izofony 50 dB na granice działek „Osady Modrzewek”.
]

#v(14pt)

#align(right)[
  #block(breakable: false, width: 6.5cm)[
    #set par(justify: false)
    Z poważaniem
    #v(26pt)
    #line(length: 100%, stroke: (dash: "dotted", thickness: 0.5pt, paint: luma(100)))
    #v(-4pt)
    #align(center)[#text(size: 10pt)[Paweł Sierszeń]]
  ]
]
