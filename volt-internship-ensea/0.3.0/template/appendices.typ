// FICTIONAL EXAMPLE: replace with your own content
#let annexes() = [
  = Relevés du courant moyen <releves>
  Chaque relevé dure une heure, à 20~°C, avec une mesure toutes les 5~minutes.

  #figure(
    table(
      columns: 2,
      table.header([Prototype], [Courant moyen (µA)]),
      [N° 1], [7,8],
      [N° 2], [8,0],
      [N° 3], [7,9],
    ),
    caption: [Courant moyen des trois prototypes],
  )
]
