# Fall 2026 Module 1 Website and Logistics Deck Design

## Scope

Update the Fall 2026 Module 1 website and Week 0 logistics deck while preserving
the site's current presentation and the deck's current Touying visual style.

## Weekly Schedule

The home-page schedule will use one row per lecture so that each meeting has an
unambiguous date, source assignment, topic focus, test status, and material
link. The columns will be:

`Week | Day/date | Lecture | Source sections | Focus | Test | Materials`

Source assignments and topics will match `26Fall/web/docs/details.md` exactly.
The Materials cells will link only the learning sheets used in that lecture.
Lecture 1 will additionally link the Week 0 logistics slides. Lecture 9 is a
test-only meeting and will not link a learning sheet.

## Published Materials

The website build will stage the Week 0 logistics PDF alongside the three
learning-sheet PDFs and the merged learning sheets. All home-page links will
target these staged files under `docs/pdfs/` so the links work locally and on
GitHub Pages.

## Week 0 Deck

The deck will retain its visual template and useful guidance on self-paced
learning, learning-sheet strategies, and using AI without outsourcing thinking.
Obsolete Summer-session facts will be replaced with the Fall 2026 facts from
the website:

- Module 1 runs from 2 to 30 September 2026.
- Lectures meet Monday and Wednesday, 10:30-11:50, in E1-134; Lecture 9 ends
  at 11:00.
- Labs meet Monday, 12:00-12:50, in E1-134.
- Four 30-minute closed-book tests occur at the beginnings of Lectures 3, 5,
  7, and 9 and cover the preceding two lectures.
- An instructor-provided cheat sheet and ordinary calculator are allowed.
- Tests contribute 16% and mandatory learning-sheet answers submitted through
  the course AI platform contribute 4%.
- The course AI platform is required for learning activities; AI tools are not
  allowed during tests.
- Tiers 1 and 2 are the test priorities; Tier 3 is optional and not tested.

Unsupported Summer/drop-period claims will be removed. The lab section will be
retained and updated with the confirmed Fall lab schedule.

## Validation and Deployment

The deck source will pass the Typst cleaner check and compile with Typst. The
resulting PDF will be checked for metadata, extractable text, stale-session
phrases, and representative rendered pages. The MkDocs site will build in
strict mode, and its generated links will be checked. The generated site will
then be synchronized to the prepared `gh-pages` checkout for a scoped commit
and proxy-based push.
