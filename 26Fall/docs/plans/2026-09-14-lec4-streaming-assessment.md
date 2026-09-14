# Lec4 Streaming Assessment Implementation Plan

> **For Codex:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Create distinct 120-point test and validation papers for Lec 4, covering Learning Sheet 1 Sections 9-10 and Learning Sheet 2 Sections 1-6, plus a separate Morris-counter question bank.

**Architecture:** Reuse the local DSAA1001 Typst test template without modifying it. Each live paper has eight 5-point conceptual multiple-choice questions, two 20-point medium questions, and one 40-point hard question; the validation paper matches the test's scope and cognitive demand through different settings and solution routes. Store the unused proof-oriented hard question in a standalone bank.

**Tech Stack:** Typst, `lectures/templates/test.typ`, `typst compile`, `typst-clean`, Poppler PDF tools, and rasterized-page inspection.

---

### Task 1: Author The Test

**Files:**
- Create: `lectures/lec4/4.test.typ`
- Read: `lectures/week1/1.web-learning-sheet.typ`
- Read: `lectures/week2/2.web-learning-sheet.typ`
- Read: `lectures/lec2/2.test.typ`

**Steps:**
1. Import `../templates/test.typ` and configure a Week 4, 30-minute, 120-point test.
2. Add one 5-point MC question for each of the eight scoped content units.
3. Add a 20-point sum/CLT/covariance question with explicit subpart marks.
4. Add a 20-point entropy/KL/decision question that distinguishes predictive score from operational loss.
5. Add the approved 40-point integrated reservoir/hash/Bloom-filter question.
6. Add concise, fully worked solutions and writing-space heights comparable to the revised Lec 2 test.
7. Finish with `#test-footer()`.

### Task 2: Author The Validation Paper

**Files:**
- Create: `lectures/lec4/4.validation.typ`
- Read: `lectures/lec4/4.test.typ`
- Read: `lectures/lec2/2.validation.typ`

**Steps:**
1. Configure the same template with `variant: "validation"` and exact source references.
2. Keep the 40/20/20/40 allocation and the eight-unit MC coverage.
3. Use different examples, values, misconceptions, and solution routes from the test.
4. Make Question 9 an exact-convolution and limit-theorem interpretation problem.
5. Make Question 10 a Morris/averaging/Chebyshev guarantee problem.
6. Make Question 11 an entropy/KL decision audit with support mismatch and smoothing.
7. Add complete solutions and finish with `#validation-footer()`.

### Task 3: Record The Alternative Hard Question

**Files:**
- Create: `lectures/lec4/question_bank.typ`

**Steps:**
1. Make the bank standalone and import the shared test helpers.
2. Record the approved-unused base-b Morris-counter question with its 8/14/8/10 point allocation.
3. Include the conditional first-moment proof, second-moment variance derivation, base comparison, and Chebyshev calculation in the solution.
4. Do not include this question in either live paper.
5. Compile the bank to a temporary PDF and discard no source artifacts.

### Task 4: Compile And Verify Deliverables

**Files:**
- Create: `lectures/lec4/4.test.pdf`
- Create: `lectures/lec4/4.test-sol.pdf`
- Create: `lectures/lec4/4.validation.pdf`
- Create: `lectures/lec4/4.validation-sol.pdf`

**Steps:**
1. Run `typst-clean --check` on all three Typst sources when the cleaner is available.
2. Compile each live source with default hidden solutions.
3. Compile each live source with `--input hide-solution=false` for its `-sol.pdf` output.
4. Compile `question_bank.typ` with visible solutions to a temporary PDF.
5. Check PDF size, A4 metadata, page count, question count, 120-point total, and solution visibility using `pdfinfo` and `pdftotext`.
6. Verify the MC answer distribution is not positionally patterned and the test and validation prompts are not near-duplicates.
7. Rasterize and inspect every page for clipping, overflow, excessive blank pages, and illegible equations.
8. Run `git diff --check` on the scoped source and planning files.
