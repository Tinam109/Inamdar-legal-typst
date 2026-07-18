This repository is a Typst document workspace intended for Codex-assisted editing from desktop or mobile.

Permanent instructions for future Codex tasks:

- Work directly in Typst. Do not use Markdown as an intermediate format unless the user explicitly asks for a conversion artifact.
- Treat `main.typ` as the document entry point.
- Keep reusable styling, page layout, and typography in `template.typ`.
- Keep document content in the `content` directory.
- Put images, diagrams, and other document resources in `assets`.
- Compile after every substantial document change with `typst compile main.typ build/document.pdf`.
- Fix all Typst compilation errors before finishing.
- Before finishing, check for overflowing tables, broken references, bad page breaks, orphaned headings, misplaced figures, inconsistent heading levels, and citation problems.
- Preserve the existing template unless a requested change requires modifying it.
- Avoid committing generated PDFs unless explicitly requested.
- Never commit API keys, tokens, passwords, or other secrets.
- Summarize changed files and validation results when completing a task.
