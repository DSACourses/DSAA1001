# Lec4 Streaming Assessment Design

## Scope

The assessment covers DSAA1001 Learning Sheet 1, Sections 9-10, and Learning
Sheet 2, Sections 1-6. The source files are
`lectures/week1/1.web-learning-sheet.typ` and
`lectures/week2/2.web-learning-sheet.typ`. The papers belong in
`lectures/lec4` and follow the template, format, and difficulty of the Lec 2
counterparts.

## Assessment Architecture

Create two distinct 30-minute, 120-point papers:

- `4.test.typ`: the assessed paper.
- `4.validation.typ`: an open-book, AI-allowed practice paper.

Each paper uses `lectures/templates/test.typ` and contains:

- Part A: eight conceptual multiple-choice questions at 5 points each (40).
- Question 9: a medium written question (20).
- Question 10: a medium written question (20).
- Question 11: a hard written question with explicit subpart marks (40).

The test MC questions sample sums and limits, entropy and KL, stream state,
randomized guarantees, reservoir sampling, Morris counting, hash assumptions,
and Bloom filters. Test Question 9 covers sum moments, a CLT approximation,
and covariance. Test Question 10 separates predictive comparison by
cross-entropy or KL from operational decisions by expected loss. Test Question
11 is the approved integrated streaming-monitor problem combining reservoir
uniformity, pairwise-independent hashing, Bloom-filter false positives, and
the consequences of one-sided error.

The validation paper preserves the allocation and cognitive demand without
using near-duplicate questions. Its medium questions use exact convolution,
LLN and CLT interpretation, Morris estimation, averaging, and Chebyshev. Its
hard question audits an entropy/KL decision problem involving support
mismatch, smoothing, and operational loss.

## Question Bank

Record the unused hard alternative in `lectures/lec4/question_bank.typ`. It is
a self-contained base-b Morris-counter question requiring an unbiasedness
proof, a second-moment and variance derivation, a base comparison, and an
averaging/Chebyshev calculation. Include its complete solution, but do not
reuse it in either live paper. Compile it to a temporary PDF only to validate
Typst syntax.

## Output And Verification

Produce student and revealed-solution PDFs for the test and validation paper.
Check point totals, question counts, source references, solution visibility,
PDF metadata, extracted text, and rendered pages. Keep the shared template and
Lec 2 files unchanged.
