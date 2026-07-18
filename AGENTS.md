This repository is a Typst document workspace intended for Codex-assisted editing from desktop or mobile.

Permanent instructions for future Codex tasks:

- Work directly in Typst. Do not use Markdown as an intermediate format unless the user explicitly asks for a conversion artifact.
- Treat `main.typ` as the document entry point and keep it as a one-line selector for the active document.
- Use the closest starter in `documents/`: `corporate-memo.typ`, `formal-legal-letter.typ`, `family-letter.typ`, or `family-brief.typ`.
- Preserve the shared Inamdar visual system in `styles/inamdar.typ`: A4 paper, Libertinus Serif, navy/gray corporate accents, restrained rules, compact headings, subject bars, metadata grids, and consistent signatures.
- Put document-specific content in `documents/`. Create a clearly named copy when a new document should be retained separately.
- Put images, diagrams, and other document resources in `assets`.
- Compile after every substantial document change with `typst compile main.typ build/document.pdf`.
- Also compile every starter after changing `styles/inamdar.typ` so shared changes cannot silently break another format.
- Fix all Typst compilation errors before finishing.
- Before finishing, check for overflowing tables, broken references, bad page breaks, orphaned headings, misplaced figures, inconsistent heading levels, and citation problems.
- Do not paste a full set of layout rules into a document. Reuse or extend `styles/inamdar.typ` so future output remains consistent.
- Treat `Template Letter.pdf` as the authoritative corporate/legal reference: compact centered logo-and-name letterhead, address and phone/email beneath the name, navy divider, no running header text, sender/date grid, uppercase red subject panel, numbered clauses, full red directive panel, account table, signature, enclosures, and confidential footer.
- Do not add any top-right running title or notice to corporate/legal pages. The area above the letterhead and continuation-page body must remain blank.
- Never preserve accidental blank trailing pages from a reference PDF. Remove empty pages while matching the intended visual style.
- Replace all instructional placeholders before treating a document as final.
- Use `assets/inamdar-legal-logo.png` for corporate documents. Retain the built-in `IL` monogram only as a fallback when the image is unavailable.
- Avoid committing generated PDFs unless explicitly requested.
- Preserve the hourly GitHub artifact cleanup and `scripts/cleanup-build.ps1`; they delete only generated PDF artifacts and local `build/*.pdf` files older than four hours.
- Never commit API keys, tokens, passwords, or other secrets.
- Summarize changed files and validation results when completing a task.
