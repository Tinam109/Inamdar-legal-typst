#import "../styles/inamdar.typ": *

#show: corporate-document.with(
  footer-label: "Inamdar Legal | Confidential Financial Safeguarding",
)

#metadata(
  [
    *From:* \
    *Adv. Smeet Shah* \
    On behalf of Client Name \
    (Capacity or proposed legal role)
  ],
  [
    *Date:* #datetime.today().display("[month repr:long] [day], [year]")
  ],
)

#v(1em)
#subject-line(
  [INTIMATION OR FORMAL NOTICE REGARDING THE ACCOUNT HOLDER AND MANDATORY DIRECTIVE TO SAFEGUARD ASSETS UNDER BANK RECORDS],
  color: alert,
  label: "SUBJECT",
)
#v(1.2em)

To, \
*The Branch Manager* \
Bank or institution name \
Branch name and identification code \
City, State.

*Dear Sir / Madam,*

Under instructions from and on behalf of my client, *Client Name*, I address your office with the following mandatory directive:

1. *MATERIAL EVENT:* Record the relevant event, exact date, affected person, and supporting certificate or official document.

2. *ACCOUNT INFRASTRUCTURE:* Identify the banking, investment, deposit, or other instruments maintained at this branch or institution.

3. *VULNERABLE BENEFICIARY CONTEXT:* Explain the beneficiary's legal or medical vulnerability, the active guardianship or succession process, and why immediate protective action is required.

#pagebreak()

#callout(danger: true)[
  #align(center)[
    #text(weight: "bold", fill: alert)[
      [!] PEREMPTORY AND MANDATORY SYSTEM DIRECTIVE
    ]
  ]

  #v(0.8em)
  #text(weight: "bold")[
    STATE WHY THE ASSETS OR ACCOUNTS ARE EXPOSED TO THIRD-PARTY EXPLOITATION, MISAPPROPRIATION, OR UNAUTHORIZED DRAWDOWN.
  ]

  #v(0.7em)
  #text(weight: "bold")[
    YOU ARE HEREBY DIRECTED TO IMMEDIATELY PLACE THE REQUIRED SYSTEM-WIDE DEBIT FREEZE, STOP PAYMENT, OR REDEMPTION HOLD ON ALL LISTED ACCOUNTS AND INSTRUMENTS:
  ]

  #v(0.7em)
  #table(
    columns: (1.4fr, 1fr, 2fr),
    align: center + horizon,
    inset: 5pt,
    fill: (x, y) => if y == 0 { rgb("FFF0F0") } else { none },
    [*Account / Folio / Certificate No.*], [*Instrument Type*], [*Titular Name on Asset Record*],
    [#line(length: 100%, stroke: 0.5pt)], [#line(length: 100%, stroke: 0.5pt)], [#line(length: 100%, stroke: 0.5pt)],
    [#line(length: 100%, stroke: 0.5pt)], [#line(length: 100%, stroke: 0.5pt)], [#line(length: 100%, stroke: 0.5pt)],
    [#line(length: 100%, stroke: 0.5pt)], [#line(length: 100%, stroke: 0.5pt)], [#line(length: 100%, stroke: 0.5pt)],
    [#line(length: 100%, stroke: 0.5pt)], [#line(length: 100%, stroke: 0.5pt)], [#line(length: 100%, stroke: 0.5pt)],
    [#line(length: 100%, stroke: 0.5pt)], [#line(length: 100%, stroke: 0.5pt)], [#line(length: 100%, stroke: 0.5pt)],
  )

  #v(0.7em)
  #text(weight: "bold", fill: alert)[
    ABSOLUTELY NO DEBIT TRANSACTIONS, LIQUIDATIONS, TRANSFERS, SWITCHES, OR WITHDRAWALS SHALL BE PERMITTED UNTIL THE REQUIRED LEGAL ORDER IS PRODUCED DIRECTLY BEFORE THE INSTITUTION BY THE LAWFULLY APPOINTED PERSON.
  ]
]

#v(0.8em)
4. *INVENTORY VERIFICATION:* Provide an official, stamped asset summary, balance certificates, and statements for all listed accounts to support the applicable legal filing.

#v(0.6em)
#signature(
  closing: "Respectfully submitted,",
  name: "Adv. Smeet Shah",
  organization: [Inamdar Legal],
  gap: 2.2em,
)

#v(0.8em)
#text(size: 8.5pt)[
  *Encl:*
  1. Certified copy of supporting document one.
  2. Certified copy of supporting document two.
  3. Copy of the relevant legal application or order.
]
