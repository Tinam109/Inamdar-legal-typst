#import "../styles/inamdar.typ": *

#show: corporate-document.with(
  running-title: "Inamdar Legal | Urgent Banking Compliance Notice",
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

#v(0.6em)
#directive-banner[ SYSTEMIC HOLD ORDER - ACTION REQUIRED IMMEDIATELY ]

#pagebreak()

#callout(danger: true)[
  #text(weight: "bold")[
    YOU ARE HEREBY INSTRUCTED TO IMMEDIATELY APPLY THE REQUIRED SYSTEM HOLD OR DEBIT-FREEZE FLAG TO THE ACCOUNTS LISTED BELOW TO PREVENT UNAUTHORIZED TRANSACTIONS:
  ]

  #v(0.7em)
  #table(
    columns: (1.4fr, 1fr, 2fr),
    align: center + horizon,
    inset: 5pt,
    fill: (x, y) => if y == 0 { rgb("FFF0F0") } else { none },
    [*Account Number*], [*Scheme Code*], [*Account Holder Name*],
    [000000000000000], [CODE], [ACCOUNT HOLDER NAME],
    [000000000000000], [CODE], [ACCOUNT HOLDER NAME],
    [000000000000000], [CODE], [ACCOUNT HOLDER NAME],
    [000000000000000], [CODE], [ACCOUNT HOLDER NAME],
  )

  #v(0.7em)
  #text(weight: "bold", fill: alert)[
    NO DEBIT ENTRIES, CHEQUE CLEARING, ONLINE TRANSFERS, LIQUIDATIONS, OR PREMATURE TERMINATIONS SHALL BE PERMITTED UNTIL THE REQUIRED LEGAL ORDER IS PRODUCED BEFORE THE INSTITUTION.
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
