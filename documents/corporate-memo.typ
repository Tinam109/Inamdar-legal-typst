#import "../styles/inamdar.typ": *

#show: corporate-document.with(
  running-title: "Inamdar Legal | Confidential",
  footer-label: "Inamdar Legal | Confidential",
)

#metadata(
  [
    *Prepared for:* Client or recipient name \
    *Prepared by:* Tirth Inamdar \
    *Matter:* Project or matter name
  ],
  [
    *Date:* #datetime.today().display("[month repr:long] [day], [year]") \
    *Version:* 1.0 \
    *Status:* Draft
  ],
)

#v(1.2em)
#subject-line([Clear, specific memo subject])
#v(1.5em)

= 1. Executive Summary

State the purpose, central conclusion, and requested decision in a concise opening section. Replace all instructional text before issuing the document.

== Key Information

- *Owner:* Name or team responsible.
- *Deadline:* Insert the applicable date.
- *Priority:* High, medium, or routine.

= 2. Analysis

#table(
  columns: (1.2fr, 1.8fr, 1fr),
  fill: (x, y) => if y == 0 { rgb("F3F5F7") } else { none },
  [*Item*], [*Finding*], [*Status*],
  [Example item], [Replace with the relevant analysis.], [Open],
  [Example item], [Replace with the relevant analysis.], [Complete],
)

= 3. Recommendation and Next Steps

#callout(title: [Recommended Action])[
  Summarize the decision or action required, who owns it, and the completion date.
]
