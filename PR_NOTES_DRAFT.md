# PR description draft — review & edit before pasting into GitHub

## What I built

A "Reading Book Viewer" screen that:
- Loads the catalogue from `data/books.json` (bundled as a Flutter asset)
- Filters live by title or category via a search box
- Sorts by title (A-Z / Z-A) or category, via the sort menu
- Opens the matching PDF from `books/<category>/<file>` when a book is tapped,
  rendered in-app with the `pdfx` package
- Falls back to readable placeholders ("Untitled book", "Uncategorised") for
  missing `name`/`category`, and shows a friendly "couldn't open this book"
  state instead of crashing when `file` is missing or doesn't match a real
  PDF asset

## A note on the seed data

Every entry in `data/books.json` has `"name": "PLACEHOLDER"` and
`"file": "PLACEHOLDER.pdf"` — none of them match the real PDFs in `books/`.
I treated this as the intended test for "handle missing/incomplete data
gracefully" rather than a bug: every entry currently opens to a graceful
not-found state instead of a real PDF, and because every title is
identical, toggling title sort A-Z/Z-A isn't visually distinguishable in
the running app. I added unit tests (`test/book_query_test.dart`) with
synthetic, distinct titles to confirm the sort logic itself is correct.
I didn't edit the seed data, since the brief says it's loaded as-is.

## AI usage note

I used Claude Code for essentially the entire implementation — I'm not
a developer and said so upfront. My part was describing the goal from the
README, answering questions about scope/priorities, reviewing what was
built at a plain-language level, and manually testing the running app in
a browser (list, search, sort, tap-to-open) to confirm it behaved as
expected before it went further.

Prompting strategy: rather than one big "build the whole thing" prompt, we
went step by step — model → repository/data loading → list screen → PDF
viewer → wiring it up — with a verification pass after (`flutter analyze`,
`flutter test`) rather than trusting that generated code compiled.

Where I caught something (with Claude's help, since I can't read Dart):
when I tried "Title (Z-A)" in the running app it looked like nothing
happened. Instead of accepting "that's fine," we treated it as a bug report,
inspected the sort code together, and found the real cause: `data/books.json`
gives every book the exact same placeholder title, so an A-Z vs Z-A toggle
has nothing to visibly reorder. To actually verify the sort code (not just
the look of it), the logic was pulled into `lib/utils/book_query.dart` and
covered with unit tests using distinct made-up titles — those pass and
prove titleAsc/titleDesc genuinely sort in opposite order.

## What I'd do with more time

- Add unit tests for `Book.fromJson` directly (currently only exercised
  indirectly)
- Persist the last search/sort choice
- Show a thumbnail or first-page preview in the list instead of a generic
  book icon
- Get more hands-on with the Dart code myself instead of relying on
  Claude for the full implementation

## Things I wasn't sure about

- Whether `data/books.json`'s placeholder values were intentional test data
  or a seeding mistake — built defensively for either case, happy to
  discuss
- Whether the `books/<category>/<file>` path convention (inferred from the
  folder names matching `category` values, since the seed JSON's `file`
  field doesn't hint at a subfolder) matches what real data would look like
