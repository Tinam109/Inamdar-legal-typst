= Starter Document

This starter document demonstrates a maintainable Typst setup for professional writing. The content lives in this file, while page layout and typography live in `template.typ`. That separation keeps routine edits simple and makes visual changes easier to review @typst2024.

Here is a sample footnote for supporting context.#footnote[Footnotes are useful for brief clarifications that would interrupt the main paragraph.]

== Example Heading

Use headings to create a clear structure. A future Codex task can replace this section with a proposal, report, brief, article, or any other polished document while preserving the existing template.

=== Bullet List

- Keep one idea per bullet.
- Prefer direct, scannable language.
- Use consistent grammar across list items.

=== Numbered List

+ Draft the document in Typst.
+ Compile it locally or through GitHub Actions.
+ Review the generated PDF.
+ Revise the source and compile again.

== Example Table

#table(
  columns: (1.1fr, 1.8fr, 1.5fr),
  align: horizon + left,
  table.header(
    [Area],
    [Purpose],
    [Primary file],
  ),
  [Entry point],
  [Connects metadata, template, and content.],
  [`main.typ`],
  [Styling],
  [Defines reusable page layout and typography.],
  [`template.typ`],
  [Content],
  [Holds document-specific prose and examples.],
  [`content/body.typ`],
)

== Quotation

#quote(attribution: [Example project note])[
  A good document workspace should make the next edit obvious, the next build repeatable, and the final PDF easy to retrieve.
]

== Figure Placeholder

#figure(
  rect(
    width: 100%,
    height: 1.65in,
    fill: rgb("#f3f6f8"),
    stroke: 0.8pt + rgb("#c6d0da"),
    radius: 4pt,
  )[
    #align(center + horizon)[
      #text(fill: rgb("#52616f"))[Place an image in `assets/` and replace this placeholder.]
    ]
  ],
  caption: [Figure placeholder for a future image or diagram.]
)

== Citations

Typst supports bibliographies directly from BibTeX-style files. This example cites a sample source @doe2024 and the Typst documentation @typst2024.

#bibliography("../references.bib", title: [References])
