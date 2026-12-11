// Broszura do druku: 2 arkusze A4 poziomo, druk dwustronny (obracanie wzdłuż krótszej krawędzi), złożyć i zszyć.
// Najpierw skompiluj 04_ulotka_dla_mieszkancow_A5.typ.
#set page(width: 297mm, height: 210mm, margin: 0pt)
#let src = "04_ulotka_dla_mieszkancow_A5.pdf"
#let sheet(l, r) = grid(columns: (148.5mm, 148.5mm),
  image(src, page: l, width: 148.5mm), image(src, page: r, width: 148.5mm))
#sheet(8, 1)
#pagebreak()
#sheet(2, 7)
#pagebreak()
#sheet(6, 3)
#pagebreak()
#sheet(4, 5)
