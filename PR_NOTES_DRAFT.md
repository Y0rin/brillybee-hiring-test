# PR description draft (paste into GitHub, then delete this file)

## What I built

A "Reading Book Viewer" screen (`lib/screens/book_list_screen.dart`) that:
- Loads the catalogue from `data/books.json` (bundled as a Flutter asset)
- Filters live by title or category via a search box
- Sorts by title (A-Z / Z-A) or category, via the sort menu
- Opens the matching PDF from `books/<category>/<file>` when a book is tapped,
  rendered in-app with the `pdfx` package
- Falls back to readable placeholders ("Untitled book", "Uncategorised") for
  missing `name`/`category`, and shows a friendly "couldn't open this book"
  screen instead of crashing when `file` is missing or doesn't match a real
  PDF asset

## A note on the seed data

Every entry in `data/books.json` currently has `"name": "PLACEHOLDER"` and
`"file": "PLACEHOLDER.pdf"` — none of them match the real PDFs in `books/`.
I treated this as the intended test for "handle missing/incomplete data
gracefully" rather than a bug: the PDF viewer's error handling covers this
case the same way it'd cover a genuinely missing file, so every entry
currently opens to the graceful not-found state instead of a real PDF. I
didn't edit the seed data itself, since the brief says it's loaded as-is.

## AI usage note

I used [Claude Code / ChatGPT — edit to match what you actually used] while
building this. Roughly:
- [Describe your actual prompting: e.g. "I asked for the Book model and
  repository first, reviewed the null-handling logic myself, then asked for
  the list screen with search/sort, then the PDF viewer."]
- Caught it getting wrong: [edit — e.g. "the AI's first version tried to
  match books.json's `file` field literally against asset paths without
  handling the placeholder/missing-file case as a first-class UI state — I
  asked for that to be handled explicitly instead of just try/catching
  silently."]
- I read and understood every file before accepting it; anything I wasn't
  sure about is called out below.

## What I'd do with more time

- Add unit tests for `Book.fromJson` and the search/sort logic directly
  (the current test is a widget-level smoke test)
- Persist the last search/sort choice
- Show a thumbnail or first-page preview in the list instead of a generic
  book icon
- Confirm the `books/<category>/<file>` path convention against real
  (non-placeholder) data — I inferred it from the folder names matching the
  `category` values, since the seed JSON's `file` field doesn't hint at a
  subfolder

## Things I wasn't sure about

- Whether `data/books.json`'s placeholder values were intentional test data
  or a seeding mistake — I asked in the PR/brief per "ask if unclear," and
  built defensively for either case
- Exact PDF-viewer package choice (`pdfx`) — not license-restricted like some
  alternatives, but a different one could be preferred if there's a house
  standard
