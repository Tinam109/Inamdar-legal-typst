#let project(title: "Untitled Document", subtitle: none, author: "Unknown Author", date: none, body) = {
  set document(title: title, author: author)
  set page(
    paper: "us-letter",
    margin: (
      top: 0.85in,
      bottom: 0.85in,
      left: 0.8in,
      right: 0.8in,
    ),
    numbering: "1",
    number-align: center + bottom,
  )
  set text(
    size: 11pt,
    lang: "en",
    region: "us",
    fill: rgb("#202428"),
  )
  set par(
    leading: 0.62em,
    spacing: 0.72em,
    justify: true,
  )
  set heading(numbering: "1.1")
  set list(indent: 1.2em, body-indent: 0.45em)
  set enum(indent: 1.2em, body-indent: 0.45em)
  set table(
    stroke: rgb("#d7dde3"),
    gutter: 0pt,
    inset: 7pt,
  )
  set quote(block: true)

  show link: set text(fill: rgb("#245a9c"))
  show heading.where(level: 1): set text(size: 18pt, weight: "bold", fill: rgb("#17324d"))
  show heading.where(level: 2): set text(size: 14pt, weight: "bold", fill: rgb("#243b53"))
  show heading.where(level: 3): set text(size: 12pt, weight: "bold", fill: rgb("#394b59"))
  show table.cell.where(y: 0): set text(weight: "bold", fill: rgb("#17324d"))

  align(center)[
    #v(1.2in)
    #text(size: 26pt, weight: "bold", fill: rgb("#17324d"))[#title]
    #if subtitle != none [
      #v(0.35in)
      #text(size: 14pt, fill: rgb("#52616f"))[#subtitle]
    ]
    #v(0.7in)
    #text(size: 12pt)[#author]
    #v(0.15in)
    #text(size: 10pt, fill: rgb("#52616f"))[#date]
  ]

  pagebreak()
  outline(title: [Contents], indent: auto)
  pagebreak()

  body
}
