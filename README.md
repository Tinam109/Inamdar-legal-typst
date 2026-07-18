# Consistent Typst Document Workspace

This repository produces polished A4 PDFs in a repeatable Inamdar-style visual system. The source is Typst (`.typ`), even when document text is pasted into chat or supplied as notes.

## Choose a format

Four starters cover the supplied examples:

| Starter | Best for |
| --- | --- |
| `documents/corporate-memo.typ` | Proposals, reports, travel plans, internal memos, and structured briefs |
| `documents/formal-legal-letter.typ` | Notices, compliance directions, institutional letters, and enclosure-based correspondence |
| `documents/family-letter.typ` | Warm personal letters with recipient details and a signature |
| `documents/family-brief.typ` | Family plans, itineraries, budgets, and polished non-letter documents |

The current completed matter is stored separately as `documents/succession-consultancy-appointment.typ`, including its acceptance signature schedule and family tree.

`main.typ` selects the active document. The formal legal letter is selected by default and follows the supplied `Template Letter.pdf`: compact logo/name/contact letterhead, no running header text, red legal directive treatment, and confidential footer. Change its include line to select a different starter:

```typst
#include "documents/family-letter.typ"
```

The selected document compiles to `build/document.pdf`.

## The easiest prompt to use

From a phone or desktop, paste your notes and ask Codex:

> Turn these notes into a finished Typst document. Choose the closest starter from `documents/`, preserve the shared Inamdar styling, replace all placeholders, set it as the active document in `main.typ`, compile it, and visually check the PDF.

For a known format, be specific:

> Create a formal legal letter from these notes using `documents/formal-legal-letter.typ`. Keep the facts exactly as provided, flag missing facts with clear blanks, compile it, and visually inspect the PDF.

## How consistency is enforced

`styles/inamdar.typ` owns the common typography, A4 page geometry, colors, heading hierarchy, headers, footers, letterheads, subject bars, metadata blocks, callouts, tables, and signatures. Individual documents contain only their metadata and content.

Future edits should change the shared style only when every format should change. A one-off document should use the existing components instead of duplicating layout code.

Corporate documents use `assets/inamdar-legal-logo.png` by default. The built-in `IL` monogram remains available as a fallback by passing `logo-path: none` through the corporate document setup.

## Build and retrieve the PDF

Compile locally with:

```bash
typst compile main.typ build/document.pdf
```

The GitHub Actions workflow also compiles the active document, validates all document starters, and uploads `document.pdf` as the `typst-document` artifact. An hourly cleanup removes the artifact after it is more than four hours old. From a phone, open the repository's Actions tab, select the latest successful run, and download the artifact within four hours. If it has expired, use **Run workflow** to build a fresh copy.

## Automatic PDF cleanup

GitHub checks hourly and deletes `typst-document` PDF artifacts once they are more than four hours old. GitHub can occasionally delay scheduled runs, so deletion is normally within four to five hours rather than at an exact minute. The one-day upload retention remains as a fallback because GitHub's upload setting accepts whole days. Source files, templates, the logo, and Git history are not deleted.

On the Windows computer, Task Scheduler runs `scripts/cleanup-build.ps1` hourly. The script deletes only PDF files directly inside `build/` when they are older than four hours. It does not recurse into other folders or delete Typst source files.

To run the same cleanup manually:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File scripts/cleanup-build.ps1
```

## Repository map

```text
main.typ                       active-document selector
styles/inamdar.typ             shared visual system
documents/corporate-memo.typ   corporate starter
documents/formal-legal-letter.typ
documents/family-letter.typ
documents/family-brief.typ
documents/succession-consultancy-appointment.typ
assets/                        logos and document images
build/document.pdf             local compiled output (not committed)
scripts/cleanup-build.ps1      four-hour local PDF cleanup
```

`template.typ` and `content/body.typ` remain as the original generic starter for reference, but the four Inamdar starters are the preferred path for new work.
