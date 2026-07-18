#let navy = rgb("1A365D")
#let slate = rgb("666666")
#let border = rgb("D9DEE5")
#let pale = rgb("F7F8FA")
#let alert = rgb("B91C1C")

#let base-document(
  header: none,
  footer-label: none,
  text-size: 11pt,
  body,
) = {
  set page(
    paper: "a4",
    margin: (top: 3cm, bottom: 3cm, left: 2.5cm, right: 2.5cm),
    header: header,
    footer: context {
      let page-number = counter(page).get().first()
      align(center, text(9pt, fill: slate)[#if footer-label == none {
        [Page #page-number]
      } else {
        [#footer-label | Page #page-number]
      }])
    },
  )
  set text(font: "Libertinus Serif", size: text-size, fill: black)
  set par(justify: true, leading: 0.75em)
  set list(body-indent: 0.6em, tight: false)
  set enum(indent: 0.5em, body-indent: 0.6em, tight: false)
  set table(inset: 7pt, stroke: 0.5pt + border)

  show heading.where(level: 1): it => block(below: 1em, above: 1.5em)[
    #text(size: 12pt, weight: "bold", fill: navy)[#it.body]
  ]
  show heading.where(level: 2): it => block(below: 0.8em, above: 1.2em)[
    #text(size: 11pt, weight: "bold", fill: navy)[#it.body]
  ]

  body
}

#let logo-mark() = rect(
  width: 4.8em,
  height: 4.8em,
  fill: navy,
  stroke: none,
)[
  #align(center + horizon)[
    #text(size: 16pt, weight: "bold", fill: white)[IL]
  ]
]

#let corporate-letterhead(
  firm: "INAMDAR LEGAL",
  tagline: "Advocates & Legal Consultants",
  contact: "413 Homeland City, Piplod, Surat - 395007 | contact@inamdarlegal.com",
  logo-path: "../assets/inamdar-legal-logo.png",
) = [
  #v(0.2em)
  #align(center)[
    #grid(
      columns: (auto, auto),
      gutter: 14pt,
      align: horizon,
      if logo-path == none {
        logo-mark()
      } else {
        image(logo-path, height: 7.2em)
      },
      align(left)[
        #text(size: 22pt, weight: "bold", tracking: 1.5pt, fill: navy)[#firm] \
        #v(5pt)
        #text(size: 10pt, fill: slate, style: "italic")[#tagline] \
        #v(5pt)
        #text(size: 9pt, fill: slate, style: "italic")[#contact]
      ],
    )
  ]
  #v(0.8em)
  #line(length: 100%, stroke: 1pt + navy)
  #v(1.5em)
]

#let personal-letterhead(title, subtitle: none, accent: black) = [
  #v(0.2em)
  #align(center)[
    #text(size: 22pt, weight: "bold", tracking: 2pt, fill: accent)[#title]
    #if subtitle != none [
      #v(4pt)
      #text(size: 10pt, fill: slate, style: "italic")[#subtitle]
    ]
  ]
  #v(0.8em)
  #line(length: 100%, stroke: 1pt + accent)
  #v(1.5em)
]

#let subject-line(subject, color: navy, label: "Subject") = block(
  width: 100%,
  fill: rgb("FAFAFA"),
  inset: 10pt,
  radius: 0pt,
  stroke: (left: 3pt + color, rest: 0.5pt + rgb("E5E5E5")),
)[
  #set par(leading: 0.4em)
  *#label: #subject*
]

#let metadata(left-content, right-content) = grid(
  columns: (1.1fr, 0.9fr),
  row-gutter: 8pt,
  [#left-content],
  align(right)[#right-content],
)

#let callout(title: none, danger: false, body) = {
  let color = if danger { alert } else { slate }
  let fill-color = if danger { rgb("FFF5F5") } else { pale }
  block(
    width: 100%,
    fill: fill-color,
    inset: 11pt,
    radius: 2pt,
    stroke: if danger {
      1pt + alert
    } else {
      (left: 3pt + color, rest: 0.5pt + border)
    },
  )[
    #if title != none [
      #text(weight: "bold", fill: color)[#title]
      #v(0.5em)
    ]
    #body
  ]
}

#let directive-banner(body) = block(
  width: 100%,
  fill: rgb("FFF7F7"),
  inset: 10pt,
  radius: 2pt,
  stroke: 1pt + alert,
)[
  #align(center)[
    #text(weight: "bold", fill: alert)[[!] #body]
  ]
]

#let signature(
  closing: "Very truly yours,",
  name: "Name",
  credentials: none,
  organization: none,
  gap: 2.5em,
) = [
  #block(breakable: false)[
    #closing \
    #v(gap)
    *#name* \
    #if credentials != none [
      #text(size: 10pt, fill: slate)[#credentials] \
    ]
    #if organization != none [
      #text(weight: "bold", fill: navy)[#organization]
    ]
  ]
]

#let corporate-document(
  running-title: "Inamdar Legal | Confidential",
  footer-label: "Inamdar Legal | Confidential",
  logo-path: "../assets/inamdar-legal-logo.png",
  body,
) = {
  let running-header = context {
    align(right, text(8pt, fill: slate, style: "italic")[#running-title])
  }
  base-document(header: running-header, footer-label: footer-label)[
    #corporate-letterhead(logo-path: logo-path)
    #body
  ]
}

#let personal-document(
  title: "PERSONAL DOCUMENT",
  subtitle: none,
  running-title: none,
  footer-label: none,
  letter: false,
  body,
) = {
  let running-header = if letter {
    context { [] }
  } else if running-title == none {
    none
  } else {
    context {
      if counter(page).get().first() > 1 {
        align(right, text(8pt, fill: slate, style: "italic")[#running-title])
      }
    }
  }
  base-document(
    header: running-header,
    footer-label: footer-label,
    text-size: if letter { 12pt } else { 11pt },
  )[
    #personal-letterhead(title, subtitle: subtitle, accent: if letter { black } else { navy })
    #body
  ]
}
