#import "../styles/inamdar.typ": *

#show: personal-document.with(
  title: [AAYUSHI & TIRTH],
  subtitle: [Our next great escape | A proposal to wander together],
  running-title: [Aayushi & Tirth | Shared Plans],
  footer-label: [Aayushi & Tirth],
)

#text(style: "italic", fill: rgb("333333"))[
  Begin with a short personal introduction that explains why this plan matters and what you hope to experience together.
]

#v(0.8em)
#metadata(
  [
    *Plan:* Destination or family project \
    *Location:* City or region \
    *Preference:* Important shared requirement
  ],
  [
    *Duration:* Number of days \
    *Timeline:* Month and year \
    *Version:* 1.0
  ],
)

#v(0.7em)
#subject-line([A clear description of the shared plan])
#v(1.5em)

= 1. Overview and Budget

Summarize the plan, expected cost, and the reasoning behind the preferred option.

#table(
  columns: (2.2fr, 1fr),
  fill: (x, y) => if y == 0 { rgb("F3F5F7") } else { none },
  [*Expense Category*], [*Estimated Cost*],
  [Travel or transport], [INR 0],
  [Lodging and activities], [INR 0],
  [*Projected Total*], [*INR 0*],
)

= 2. Main Plan

== Day or Phase 1

- *Morning:* Add the first activity or task.
- *Afternoon:* Add the next activity or task.
- *Evening:* Add the closing activity or decision.

= 3. Checklist

- [ ] Confirm dates and availability.
- [ ] Complete reservations or required paperwork.
- [ ] Review the final budget together.

#v(0.8em)
#signature(closing: "With love,", name: "Tirth", gap: 1.2em)
