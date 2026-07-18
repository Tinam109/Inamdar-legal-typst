#import "../styles/inamdar.typ": *

#show: corporate-document.with(
  running-title: "Inamdar Legal | Confidential Legal Communication",
  footer-label: "Inamdar Legal | Confidential",
)

#metadata(
  [
    *From:* \
    Adv. Smeet Shah \
    On behalf of: Client name
  ],
  [
    *Date:* #datetime.today().display("[month repr:long] [day], [year]") \
    *Reference:* IL/000/2026
  ],
)

#v(0.7em)
#subject-line([Formal notice regarding the stated matter], color: alert)
#v(0.7em)

To, \
*The Branch Manager / Nodal Officer / Compliance Head* \
Institution name \
City and postal code

*Dear Sir / Madam,*

Under instructions from my client, *Client Name*, I address your office regarding these facts and required actions:

1. *BACKGROUND:* Set out the first material fact with exact dates and supporting records.

2. *LEGAL OR ADMINISTRATIVE CONTEXT:* Explain the applicable status, authority, or proceeding.

3. *REQUIRED ACTION:* State precisely what the recipient must do and by when.

#v(0.5em)
#callout(title: [MANDATORY DIRECTIVE], danger: true)[
  *Insert the exact protective, compliance, freeze, preservation, or response instruction. Identify the affected records or instruments and the condition for lifting the directive.*
]
#v(0.5em)

4. *DOCUMENTS AND CONFIRMATION:* List the enclosures and the written acknowledgment required.

Kindly acknowledge receipt and confirm the action taken, including its effective date and time. *Enclosures:* List all attached supporting documents.

#v(0.4em)
#signature(
  closing: "Respectfully submitted,",
  name: "Adv. Smeet Shah",
  organization: [Inamdar Legal],
  gap: 1.2em,
)
