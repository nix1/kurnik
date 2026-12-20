// Brief dla organizacji pozarządowych – 3 strony A4.
// Zasada: ustalenia już obecne w aktach (opinie organów, pismo Fazy 1 z 21.12.2026, dane inwestora). Rezerwy na konsultacje (art. 33 OOŚ)
// i odwołanie do SKO są opisane tylko jako obszary, bez szczegółów – szczegóły po rozmowie i uzgodnieniu poufności.

#set document(
  title: "Brief dla organizacji pozarządowych – ferma kurcząt w Modrzewku (ZOS.6220.10.2025.MJ)",
  author: "Mieszkańcy sołectwa Modrzewek i okolic",
)

#let navy = rgb("#1e3a5f")
#let accent = rgb("#b91c1c")
#let green = rgb("#166534")
#let ink = rgb("#1f2937")
#let muted = rgb("#6b7280")
#let rule = rgb("#d1d5db")
#let tint = rgb("#f3f6fa")
#let warnbg = rgb("#fef2f2")
#let okbg = rgb("#f0fdf4")

#set page(
  paper: "a4",
  margin: (top: 1.5cm, bottom: 1.4cm, x: 1.8cm),
  header: context {
    if counter(page).get().first() > 1 {
      set text(size: 7.5pt, fill: muted)
      [Brief dla organizacji pozarządowych · sprawa ZOS.6220.10.2025.MJ · Modrzewek, gm. Wolbórz]
      h(1fr)
      [#counter(page).display() / #counter(page).final().first()]
      v(-4pt)
      line(length: 100%, stroke: 0.4pt + rule)
    }
  },
)

#set text(font: ("Helvetica Neue", "Arial"), size: 9.2pt, lang: "pl", fill: ink)
#set par(justify: false, leading: 0.58em, spacing: 0.85em)
#set list(indent: 2pt, body-indent: 6pt, spacing: 0.55em)
#set enum(indent: 2pt, body-indent: 6pt, spacing: 0.55em)

#show heading.where(level: 2): it => {
  v(9pt)
  block(below: 6pt)[#text(size: 11.5pt, weight: "bold", fill: navy, it.body)]
}

#let fact(label, value) = (
  text(size: 7.5pt, fill: muted, weight: "medium", upper(label)),
  value,
)

#let zrodlo(txt) = text(size: 7.6pt, fill: muted)[Źródło: #txt]

// Jedno ustalenie: numer | tytuł, opis, źródło
#let ustalenie(n, title, body, source) = block(
  breakable: false, width: 100%, inset: (y: 5pt), stroke: (top: 0.4pt + rule),
  grid(
    columns: (18pt, 1fr), column-gutter: 8pt,
    text(size: 13pt, weight: "bold", fill: navy, str(n)),
    [
      #text(size: 9.5pt, weight: "bold", title)
      #v(-3pt)
      #body
      #v(-3pt)
      #zrodlo(source)
    ],
  ),
)

// ─── Strona 1: decyzja w 30 sekund ─────────────────────────

#text(size: 8pt, fill: muted, weight: "medium")[
  BRIEF DLA ORGANIZACJI POZARZĄDOWYCH · SPRAWA ZOS.6220.10.2025.MJ
]
#v(-2pt)
#text(size: 17pt, weight: "bold", fill: navy)[
  Ferma kurcząt na 471 000 sztuk w Modrzewku – prosimy o wsparcie w postępowaniu środowiskowym
]
#v(-4pt)
#text(size: 10pt, fill: muted)[
  Decyzja o środowiskowych uwarunkowaniach · Burmistrz Wolborza · stan na 20 grudnia 2026 r.
]

#v(5pt)

#grid(
  columns: (1fr, 1fr), column-gutter: 10pt,
  block(width: 100%, height: 4.35cm, fill: tint, stroke: (left: 2.5pt + navy), inset: (x: 10pt, y: 8pt))[
    #text(weight: "bold", fill: navy)[Czego prosimy]
    #v(-2pt)
    + *Organizacje ekologiczne:* zgłoszenie udziału w postępowaniu na prawach strony (art. 44 ust. 1 ustawy OOŚ) i wsparcie merytoryczne.
    + *Inne organizacje* (lokalne, rolnicze, zdrowotne, prozwierzęce, mieszkańców): wniosek o dopuszczenie do udziału (art. 31 KPA) albo pomoc poza postępowaniem – ekspertyza, komunikacja, wolontariat.
    + *Rozmowę* – kilkadziesiąt minut wystarczy, by ocenić współpracę.
  ],
  block(width: 100%, height: 4.35cm, fill: warnbg, stroke: (left: 2.5pt + accent), inset: (x: 10pt, y: 8pt))[
    #text(weight: "bold", fill: accent)[Stan na 20.12.2026]
    #v(-2pt)
    Obwieszczenie o udziale społeczeństwa (art. 33 ust. 1 OOŚ) *jeszcze nie zostało opublikowane* – potwierdza to pismo UM Wolbórz z 10.12.2026 (ZOS.604.5.2026.MJ). Po publikacji biegnie *30 dni* na uwagi i wnioski.

    Organizacja może więc przygotować się *przed* otwarciem terminu.
  ],
)

#v(4pt)

#block(width: 100%, fill: tint, inset: 9pt, radius: 2pt)[
  #grid(
    columns: (2.5cm, 1fr, 2.5cm, 1fr), column-gutter: 8pt, row-gutter: 7pt,
    ..fact("Inwestycja", [6 kurników, do 471 000 szt. początkowej obsady (3,3 mln brojlerów rocznie), *1 884 DJP* – ok. 9× próg obowiązkowej oceny oddziaływania (210 DJP); wymaga też pozwolenia zintegrowanego]),
    ..fact("Lokalizacja", [dz. 215 i 216/2, obręb Modrzewek; *brak MPZP*; zabudowa mieszkaniowa przylega do granicy (dz. 216/3); OChK Doliny Wolbórki ok. 20 m (wg RDOŚ)]),
    ..fact("Organ", [Burmistrz Wolborza, ZOS.6220.10.2025.MJ; postępowanie wszczęte w październiku 2025 r.]),
    ..fact("Opinie organów", [RZGW 17.07.2026 (pismo 16.10) · RDOŚ 29.10.2026 · PPIS 06.11.2026 · Marszałek Woj. Łódzkiego 25.11.2026 (*23 kwestie*)]),
    ..fact("Kumulacja", [chlewnia inwestora na dz. 214 (231,56 DJP, decyzja z 2018 r.) i zwierzęta na dz. 130; osiedle „Osada Modrzewek” z wydanymi warunkami zabudowy]),
    ..fact("Akta", [raport 241 s., 3 uzupełnienia, opinie, uzgodnienia, załączniki obliczeniowe – po OCR i z komentarzami]),
  )
]

== Dlaczego ta sprawa

- *Skala.* Ok. 2,5 ha dachów i utwardzeń, do 8 tys. t pomiotu rocznie, 71,7 tys. m³ wody z jednej studni – w zlewni Moszczanki, której stan wód RZGW ocenia jako zły.
- *Wrażliwe sąsiedztwo.* Domy przy samej granicy, osiedle z warunkami zabudowy w odległości ok. 95–210 m, granica OChK za drogą, otulina Sulejowskiego Parku Krajobrazowego ok. 270 m.
- *Dokumentacja z poważnymi lukami.* Marszałek (organ pozwolenia zintegrowanego) wskazał 23 kwestie do wyjaśnienia, a wiążące uzgodnienia RDOŚ i RZGW zapadły przed jego opinią i przed trzema uzupełnieniami raportu.

== Wasz status – co mówi ustawa

#table(
  columns: (3.6cm, 1fr),
  stroke: (x: none, y: 0.4pt + rule), inset: (x: 4pt, y: 5pt),
  [*Organizacja ekologiczna* \ art. 44 ust. 1 OOŚ],
  [Uczestniczy w postępowaniu *na prawach strony*, jeśli zgłosi chęć udziału, powołując się na cele statutowe, i *prowadzi działalność statutową w zakresie ochrony środowiska lub przyrody przez minimum 12 miesięcy przed dniem wszczęcia postępowania* – tu: od października 2024 r. lub wcześniej. Przepis nie wiąże zgłoszenia z 30-dniowym terminem na uwagi; zalecamy jednak zgłosić się najpóźniej razem z uwagami.],
  [*Odwołanie* \ art. 44 ust. 2 OOŚ],
  [Organizacja może się odwołać od decyzji, jeśli jest to uzasadnione jej celami statutowymi, *także bez wcześniejszego udziału* – odwołanie jest równoznaczne ze zgłoszeniem udziału. Nie tracicie więc drogi odwoławczej, jeśli dziś się nie zgłosicie. Udział od początku daje natomiast wgląd w akta, udział w rozprawie i wpływ na to, co urząd musi rozpatrzyć (art. 37).],
  [*Inna organizacja społeczna* \ art. 31 KPA],
  [Może żądać dopuszczenia do udziału, gdy uzasadniają to cele statutowe i interes społeczny; organ rozstrzyga postanowieniem, na odmowę przysługuje zażalenie.],
  [*Każdy* \ art. 29 i 34 OOŚ],
  [Każdy może złożyć uwagi i wnioski w terminie z obwieszczenia – także organizacja, która nie jest stroną.],
)

// ─── Strona 2: ustalenia ────────────────────────────────────

== Najważniejsze ustalenia z akt (już w obiegu)

Poniżej tylko to, co wynika z dokumentów organów albo z danych samego inwestora i zostało zestawione w piśmie do akt z 21.12.2026 r. (7 s., z załącznikami 1–4 – w załączeniu).

#ustalenie(1, [Opinia Marszałka: 23 kwestie i ryzyko odmowy pozwolenia zintegrowanego])[
  Marszałek wskazał m.in. brak wykazania spełnienia *BAT 32* (opis pominięto w tekście jednolitym raportu), konieczność uwzględnienia lokalizacji stanowisk pomiarowych emisji (bez nich odmowa pozwolenia zintegrowanego) i *niepotwierdzoną skuteczność redukcji odorów* (65%); jego zdaniem analizy zapachowe „wskazują na powodowanie odczuwania uciążliwości zapachowych przez obiekty wrażliwe”. Zaznacza, że niespełnienie BAT lub niedotrzymanie standardów jakości środowiska obliguje organ do odmowy pozwolenia zintegrowanego.
][opinia Marszałka z 25.11.2026 (KLSIV.7220.57.2025.KM), s. 2–9]

#ustalenie(2, [Sprzeczności w postanowieniu RDOŚ])[
  Pkt I.1 uzgadnia *sześć* budynków, a pkt III.1 nakazuje wykonać *„cztery budynki inwentarskie”*. Wentylatory szczytowe mają pracować tylko w dzień (pkt II.28), ale uzasadnienie (s. 9) zakłada ich pracę dzień i noc. Ekrany akustyczne: 125 m w warunku (pkt III.7), ok. 152 m w modelu. Studnia: 9 m³/h w pkt III.8, wydajność dopuszczalna 24 m³/h.
][postanowienie RDOŚ z 29.10.2026 (WOOŚ.4221.146.2025.MŁo.10), s. 1, 4, 5, 9; zał. 17a, 18a, 18c]

#ustalenie(3, [Uzgodnienia wydane przed uzupełnieniami i przed opinią Marszałka])[
  RZGW uzgodniło 17.07.2026, potem wpłynęły trzy uzupełnienia raportu; odpowiedź z 16.10.2026 to jedno zdanie, bez nowego postanowienia (art. 77 ust. 3 OOŚ). W postanowieniu RZGW pozostały dane nieaktualne: 20 zamiast 19 zbiorników LPG, 6 wobec 2 zbiorników bytowych, agregat 100 kW wobec 48 kW.
][postanowienie RZGW (17.07.2026), pismo RZGW (16.10.2026); uzupełnienia z 27.07, 11.08 i 01.10.2026]

#ustalenie(4, [Modelowanie powietrza: część większa od całości])[
  Sama chlewnia w raporcie z 2017 r. dała maksimum amoniaku 527,7 µg/m³ (z₀ = 0,102 m), a chlewnia z sześcioma kurnikami w obecnym modelu – 434,7 µg/m³ (z₀ = 0,50 m). Rozporządzenie wskazuje ważenie powierzchniowe z₀ w promieniu 50-krotności wysokości najwyższego emitora (w kumulacji 485 m); raport zastosował metodę sektorową dla 345 m. Wartość odniesienia to 400 µg/m³.
][zał. 15 (s. 14, 17), zał. 19h (s. 2), raport s. 146; rozp. MŚ Dz.U. 2010 nr 16 poz. 87, zał. 3 pkt 2.3]

#ustalenie(5, [Odory: strefa bez redukcji obejmuje zabudowę])[
  Bez redukcji 65% inwestor sam wylicza zasięg przekroczeń: ok. *380 m na wschód, 280 m na południe i zachód, 739 m na północ*, i wymienia zabudowane działki w tym zasięgu. Zasięg 380 m obejmuje w całości osiedle „Osada Modrzewek”.
][uzupełnienie z 11.08.2026, s. 12; postanowienie RDOŚ s. 8]

#ustalenie(6, [Hałas: 50,1 dB przy normie 50 dB])[
  W obliczeniach inwestora na wysokości 4 m w dzień przy dz. 216/3 wynik wynosi 50,1 dB. Na działkach osiedla nie ma żadnego punktu kontrolnego, a według mapy inwestora linia 50 dB sięga części działek (nasze odczytanie, z zastrzeżeniem art. 115 POŚ).
][zał. 18a, 18c; zał. 4 do pisma z 21.12.2026]

#ustalenie(7, [Gaz LPG: próg zakładu o zwiększonym ryzyku (50 Mg) i woda ppoż.])[
  19 zbiorników po 6 700 l: 48,65 Mg przy deklarowanych 70%, ale bez technicznego ogranicznika; przy dopuszczalnych 85% jest to ok. 55–59 Mg. Studnia (2,5 dm³/s) nie zapewnia wody do gaszenia: wymagane 10–15 dm³/s.
][raport s. 6, 55, 127; uzupełnienie z 27.07.2026 (Ad. 3); rozp. Dz.U. 2016 poz. 138; Dz.U. 2022 poz. 68; Dz.U. 2009 nr 124 poz. 1030]

#ustalenie(8, [Pomiot, JCWP i status chlewni])[
  Pomiot: 6 594–8 007 Mg rocznie; pola – zakaz RZGW; biogazownia – umowa na 9 000 Mg z pustymi polami (okres, rodzaj nawozu, rozliczenie); przechowywanie w kurnikach PPIS uznał za niedopuszczalne. Zlewnia JCWP Moszczanka Właściwa jest w złym stanie, a emisja amoniaku wyniesie 37,7 Mg/rok (art. 81 ust. 3 OOŚ w zw. z art. 68 pkt 1, 3 i 4 Prawa wodnego). Chlewnia na dz. 214 nie ma pozwolenia na budowę (wniosek z 2019 r. bez rozpatrzenia), a raport uznaje ją za „w trakcie realizacji”.
][zał. 13; postanowienie RZGW; opinia PPIS s. 7; raport s. 193, 198; zał. 1 do pisma (RWDZ GUNB); uzupełnienie z 11.08.2026, Ad. 8]

// ─── Strona 3: współpraca ───────────────────────────────────

#pagebreak(weak: true)

== W czym organizacja może najwięcej dodać

#grid(
  columns: (1fr, 1fr), column-gutter: 14pt, row-gutter: 8pt,
  [
    #text(weight: "bold", fill: navy)[Przyroda]
    #v(-3pt)
    Ocena inwentaryzacji przyrodniczej, wpływu na OChK (ok. 20 m) i otulinę SPK (ok. 270 m), depozycji azotu i amoniaku; dobór terminów obserwacji.
  ],
  [
    #text(weight: "bold", fill: navy)[IPPC i BAT]
    #v(-3pt)
    Zgodność z konkluzjami BAT dla chowu drobiu, stanowiska pomiarowe, odory – tu leży realne ryzyko dla inwestora na etapie pozwolenia zintegrowanego.
  ],
  [
    #text(weight: "bold", fill: navy)[Powietrze, odory, hałas]
    #v(-3pt)
    Weryfikacja modeli obliczeniowych (OPERAT FB, model akustyczny) przez niezależnego eksperta.
  ],
  [
    #text(weight: "bold", fill: navy)[Prawo i procedura]
    #v(-3pt)
    Strategia udziału (art. 44), rozprawa (art. 36), odwołanie do SKO i skarga do WSA, następne etapy: warunki zabudowy, pozwolenia wodnoprawne i zintegrowane.
  ],
)

#v(4pt)
#block(width: 100%, fill: tint, stroke: (left: 2.5pt + navy), inset: (x: 10pt, y: 8pt))[
  *Co jeszcze mamy.* Ponad 30 komentarzy do dokumentów sprawy oraz plan działań na czas konsultacji i odwołania, z opracowanymi uwagami w powyższych obszarach. Przekażemy je organizacji po rozmowie i uzgodnieniu, że do publikacji obwieszczenia pozostaną poufne – wcześniejsze ujawnienie pozwoliłoby inwestorowi poprawić raport przed konsultacjami.
]

== Jak możemy działać razem

#table(
  columns: (3.2cm, 1fr),
  stroke: (x: none, y: 0.4pt + rule), inset: (x: 4pt, y: 5pt),
  [*Teraz* \ do obwieszczenia],
  [Rozmowa; ocena, czy organizacja spełnia warunek z art. 44 ust. 1 (12 miesięcy działalności); przekazanie akt i materiałów; ustalenie, kto bierze które obszary.],
  [*Dzień 0 + 30 dni* \ konsultacje],
  [Zgłoszenie udziału; wniosek o rozprawę administracyjną (art. 36); uwagi merytoryczne organizacji obok indywidualnych uwag mieszkańców (art. 37 – urząd musi je rozpatrzyć i opisać w uzasadnieniu).],
  [*Po decyzji*],
  [Odwołanie do SKO w Piotrkowie Trybunalskim (14 dni od doręczenia), skarga do WSA w Łodzi; wniesienie odwołania wstrzymuje wykonanie decyzji.],
  [*Kolejne zezwolenia*],
  [Warunki zabudowy (brak MPZP), pozwolenie wodnoprawne, pozwolenie na budowę, pozwolenie zintegrowane u Marszałka – udział w postępowaniach wymagających udziału społeczeństwa.],
)

#v(2pt)
#grid(
  columns: (1fr, 1fr), column-gutter: 14pt,
  [
    #text(weight: "bold", fill: navy)[Zapewniamy]
    #v(-2pt)
    - komplet akt: oryginały, transkrypcje OCR, komentarze ze wskazaniem stron,
    - załączniki do pisma z 21.12.2026: wyciąg z rejestru GUNB, mapa sytuacyjna osiedla, plan osiedla, analiza mapy akustycznej,
    - dokumentację terenową (studnie, drogi dojazdowe) – w toku,
    - kontakt z mieszkańcami i ich udział.
  ],
  [
    #text(weight: "bold", fill: navy)[Prosimy o]
    #v(-2pt)
    - informację, czy organizacja jest zainteresowana i czy spełnia warunek z art. 44 ust. 1,
    - wskazanie osoby do kontaktu i obszarów, w których może pomóc,
    - decyzję o udziale najpóźniej na starcie 30-dniowego terminu.
  ],
)

#v(8pt)

#block(width: 100%, fill: tint, stroke: (left: 2.5pt + navy), inset: (x: 10pt, y: 8pt))[
  #text(weight: "bold")[Kontakt:] Paweł Sierszeń, Modrzewek, gm. Wolbórz · tel. +48 607 947 496 · pawelsierszen\@gmail.com \
  #text(fill: muted)[Informacje dla mieszkańców: modrzewek.pages.dev. Pełna dokumentacja źródłowa – w jednym archiwum, na życzenie.]
]
