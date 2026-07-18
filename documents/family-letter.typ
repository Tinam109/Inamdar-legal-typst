#import "../styles/inamdar.typ": *

#show: personal-document.with(
  title: [AAYUSHI & TIRTH],
  subtitle: [A personal note, thoughtfully presented],
  footer-label: none,
  letter: true,
)

#text(size: 11pt, fill: slate)[#datetime.today().display("[month repr:long] [day], [year]")] \
#underline(text(size: 11pt)[Sent personally])

#v(0.5em)
*To,* \
*Recipient Name* \
Address line 1 \
City and postal code

#v(0.8em)
#subject-line([A warm and specific subject], color: black)
#v(1em)

Dear Recipient,

Open with a natural, personal thought that sounds like you. Keep the presentation polished while allowing the language to remain warm and direct.

Use this middle section for the story, proposal, invitation, or family update. Longer letters can use headings, a short table, or a quiet callout when those elements genuinely help the reader.

Put an important date, plan, promise, or shared thought in its own short paragraph when it deserves emphasis.

Close in your own voice and make the final paragraph feel personal rather than procedural.

#v(2.5em)
#signature(closing: "Forever yours,", name: "Tirth")
