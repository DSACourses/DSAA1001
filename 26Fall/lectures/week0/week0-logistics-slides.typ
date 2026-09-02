#import "@preview/touying:0.6.1": *
#import "@preview/touying-simpl-hkustgz:0.1.2": *
#import "@preview/showybox:2.0.4": showybox

// ── raw code styling ─────────────────────────────────────────────────────────
#show raw.where(block: true): it => block(
  fill: rgb("#1d2433"),
  inset: 8pt,
  radius: 5pt,
  text(fill: rgb("#a2aabc"), it),
)

#show raw.where(block: false): box.with(
  fill: rgb("#261d334a"),
  inset: (x: 4pt, y: 2pt),
  outset: (y: 2pt),
  radius: 3pt,
)

// ── emphasis in blue ─────────────────────────────────────────────────────────
#show emph: it => text(rgb("#2563eb"), it.body)

// ── reusable colored boxes ───────────────────────────────────────────────────
#let keypoint(body) = showybox(
  frame: (
    border-color: rgb("#2563eb"),
    body-color: rgb("#eff6ff"),
    thickness: 1.5pt,
    radius: 6pt,
  ),
  body-style: (color: black),
  body,
)

#let challenge-box(body) = showybox(
  frame: (
    border-color: rgb("#dc2626"),
    body-color: rgb("#fef2f2"),
    thickness: 1.5pt,
    radius: 6pt,
  ),
  body-style: (color: black),
  body,
)

#let opportunity-box(body) = showybox(
  frame: (
    border-color: rgb("#16a34a"),
    body-color: rgb("#f0fdf4"),
    thickness: 1.5pt,
    radius: 6pt,
  ),
  body-style: (color: black),
  body,
)

#let quote-box(body) = showybox(
  frame: (
    border-color: rgb("#9333ea"),
    body-color: rgb("#faf5ff"),
    thickness: 1.5pt,
    radius: 6pt,
  ),
  body-style: (color: rgb("#581c87")),
  body,
)

#let warning-box(body) = showybox(
  frame: (
    border-color: rgb("#f59e0b"),
    body-color: rgb("#fffbeb"),
    thickness: 1.5pt,
    radius: 6pt,
  ),
  body-style: (color: black),
  body,
)

// ══════════════════════════════════════════════════════════════════════════════
//  Theme configuration
// ══════════════════════════════════════════════════════════════════════════════
#show: hkustgz-theme.with(
  lang: "en",
  font: (
    (name: "Open Sans"),
    "Source Han Sans SC",
    "Source Han Sans",
  ),
  config-info(
    title: [DSAA1001],
    subtitle: [Module 1 Overview & Logistics],
    author: [Prof. Wei Wang],
    date: [2 September 2026],
    institution: [HKUST(GZ)],
  ),
  config-common(
    handout: true,
  ),
)

#show list: set list(marker: text(fill: rgb("#005bac"))[•])

#title-slide()

// ═══════════════════════ Course Logistics ═══════════════════════
= Course Logistics

#slide(title: "Schedule & Location")[
  #set text(size: 19pt)

  #grid(
    columns: (1fr, 1fr),
    gutter: 20pt,
    [
      *Lecture*
      - Mon/Wed, 10:30--11:50
      - 2--30 September 2026
      - E1-134
      - Lecture 9 ends at 11:00
    ],
    [
      *Lab*
      - Every Monday, 12:00--12:50
      - E1-134
    ],
  )

  #v(0.8em)

  #align(left)[
    #text(size: 18pt)[*Notes*
    - Module 1 uses active, self-paced learning supported by the course AI platform and the teaching team.
    - Bring a laptop or tablet to Module 1 lectures and labs.
    ]
  ]
]

#slide(title: "Three Course Modules")[
  #set text(size: 20pt)

  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 12pt,
    [
      *Maths & Algorithms* \
      Prof. Wei Wang
    ],
    [
      *Data* \
      Prof. Lei Li
    ],
    [
      *Machine Learning* \
      Prof. Yongqi Zhang
    ],
  )

  #v(0.9em)

  #align(center)[*Module 1:* 2--30 September 2026 · *Assessment:* 20% of the course]
]

// ═══════════════════════ Module 1: New Learning Method ═══════════════════════
= Module 1: New Learning Method

#slide(title: "Why This Course Is Worth the Effort")[
  #set text(size: 15.5pt)

  According to *Expectancy-Value Theory (EVT)*, effort rises when value is high, success feels attainable, and cost is acceptable.

  #v(0.5em)

  #grid(
    columns: (1fr, 1fr),
    rows: (auto, auto),
    gutter: 20pt,
    align: top + left,
    [
      *Utility value*
      - Required for DSA/AI paths.
      - Useful across math, algorithms, data, systems, and ML.
    ],
    [
      *Attainment value*
      - We provide sheets, tests, support, and AI tools.
      - You convert them into competence and marks.
    ],
    [
      *Intrinsic value*
      - Keep curiosity alive.
      - Independent learning is a durable AI-era advantage.
    ],
    [
      *Cost*
      - Almost no extra cost: you must study anyway.
      - In-class work can beat struggling alone; DSAA3071 feedback supports this.
    ],
  )

]

#slide(title: "Why This New Approach?")[
  #set text(size: 16.8pt)

  #grid(
    columns: (1fr, 1fr),
    rows: (auto, auto),
    gutter: 20pt,
    align: top + left,
    [
      *Pacing*
      - One lecture speed cannot fit everyone.
      - Some are lost; others wait.
    ],
    [
      *Reading beats passive listening*
      - Reading exposes gaps.
      - Listening can create false mastery.
    ],
    [
      *AI-era self-learning*
      - Practice attention, retrieval, and repair.
      - Productive struggle is part of learning.
    ],
    [
      *Use required time well*
      - You must learn anyway.
      - Structured class time should make it faster.
    ],
  )
]

#slide(title: "How It Works: Session Format")[
  #set text(size: 17.5pt)

  #grid(
    columns: (1fr, 1fr),
    rows: (auto, auto),
    gutter: 20pt,
    align: top + left,
    [
      *Test*
      - Lectures 3, 5, 7, and 9.
      - Closed-book test in the first 30 minutes.
    ],
    [
      *Test coverage*
      - Each test covers the preceding two lectures.
      - Example: the Lecture 5 test covers Lectures 3 and 4.
      - Validation sheets support preparation.
    ],
    [
      *Learning time*
      - Self-paced learning-sheet work.
      - Active reading, problem solving, and repair.
      - Course AI platform + instructor support.
    ],
    [
      *Additional activities*
      - Discussion.
      - Mini-lectures or mini-research projects.
    ],
  )
]

#slide(title: "Assessment Structure")[
  #set text(size: 17.5pt)

  #grid(
    columns: (1fr, 1fr),
    gutter: 20pt,
    [
      *Module 1 assessment: 20%*
      - Four in-class tests: *16%*
      - Mandatory learning-sheet answers: *4%*
      - The four-test average determines the 16% test component.
    ],
    [
      *Test conditions*
      - Closed-book.
      - Instructor-provided cheat sheet allowed.
      - Ordinary calculator allowed.
      - No AI tools.
    ],
  )

  #v(0.5em)
  #set text(size: 15pt)
  Validation sheets use similar question types and formats, but test content and depth may vary.
]

// ═══════════════════════ Using the Learning Sheet ═══════════════════════
= Using the Learning Sheet

#slide(title: "Six Key Strategies")[
  #set text(size: 16.5pt)

  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 12pt,
    align: top + left,
    [
      *1. Focus on Tiers 1 + 2*
      - Tier 3 is optional and not tested.
      - Do not try to finish everything.
    ],
    [
      *2. Follow the logic*
      - Techniques are threaded together.
      - Do not memorize isolated tricks.
    ],
    [
      *3. Use the devices*
      - Examples, diagrams, and exercises teach.
      - Do not treat them as decoration.
    ],
  )
]

#slide(title: "Six Key Strategies (continued)")[
  #set text(size: 16.5pt)

  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 12pt,
    align: top + left,
    [
      *4. Ask, and be ready to be asked*
      - I will circulate.
      - Be ready to explain your thinking.
    ],
    [
      *5. Ask for help when stuck*
      - Productive struggle is good.
      - Spinning wheels is not.
    ],
    [
      *6. Answer questions as you learn*
      - After reasonable thinking, write down your attempt.
      - Marks are not based on whether your answers are correct.
    ],
  )

  #v(0.8em)

  #align(center)[
    *Use all resources:* materials, instructor, peers, and AI tools.
  ]
]

// ═══════════════════════ Using AI Tools ═══════════════════════
= Using AI Tools

#slide(title: "AI Tool Requirements")[
  #set text(size: 16.5pt)

  #grid(
    columns: (3fr, 2fr),
    gutter: 16pt,
    align: top + left,
    [
      *Requirements*
      - Use the course-specific AI platform for learning activities.
      - Submit mandatory learning-sheet answers through the platform.
      - Use the course platform rather than external AI tools in class.
      - Do not use AI tools during tests.
    ],
    [
      *Purpose*
      - Clarify concepts and request hints.
      - Generate examples and debug code.
      - Judge _when_ and _how_ to use AI.
      - Keep responsibility for your reasoning.
    ],
  )

  #v(0.7em)
  #warning-box[
    #set text(size: 14.5pt)
    *Verify rather than trust:* the learning sheet may contain AI-generated errors, and AI-generated answers may also be wrong.
  ]
]


#slide(title: "How to Learn with AI Without Outsourcing Thinking")[
  #set text(size: 16pt)

  #grid(
    columns: (1fr, 1fr),
    rows: (auto, auto),
    column-gutter: 12pt,
    row-gutter: 20pt,
    align: top + left,
    [
      *Read first* \
      Interpret definitions, examples, and problem statements before asking AI.
    ],
    [
      *Ask for diagnosis* \
      Prefer "where is my reasoning wrong?" to "give me the answer."
    ],
    [
      *Repair and transfer* \
      Rewrite the solution yourself; test it on a nearby variant.
    ],
    [
      *Own the attainment* \
      AI accelerates feedback; it cannot replace retrieval, judgment, or curiosity.
    ],
  )

  #v(1.2em)
  #set text(size: 11.5pt, fill: rgb("#64748b"))
  *Optional resources*
  - Feynman Technique: explain simply; find gaps; repair; repeat.
  - Socratic questioning: clarify assumptions, reasons, evidence, and alternatives.
  - Intuition & mental models: build concrete pictures before formal symbols.
  - How To Become Dangerously Self-Educated (with AI): https://www.youtube.com/watch?v=VeU6gScy92s
]

// ═══════════════════════ Labs ═══════════════════════
= Labs

#slide(title: "Lab Approach")[
  #set text(size: 18pt)

  *Schedule:* every Monday, 12:00--12:50, in E1-134. \
  *Goal:* solve the lab problem during lab time.

  #v(0.5em)

  #grid(
    columns: (1fr, 1fr),
    gutter: 14pt,
    [
      *Work mode*
      - Individual or collaborative, as appropriate.
      - Ask questions and debug with support.
    ],
    [
      *Purpose*
      - Apply learning-sheet concepts.
      - Turn theory into experiments and working code.
    ],
  )

  #v(0.8em)
  #align(center)[*Labs are where theory meets practice.*]
]

// ═══════════════════════ Summary ═══════════════════════
= Summary

#slide(title: "Key Takeaways")[
  #set text(size: 18pt)

  #grid(
    columns: (1fr, 1fr),
    gutter: 18pt,
    [
      *Logistics*
      - Lectures: Mon/Wed, 10:30--11:50
      - Labs: Monday, 12:00--12:50
      - E1-134
      - Bring a laptop or tablet
    ],
    [
      *Learning and assessment*
      - Self-paced sheet work
      - Four tests: 16%; mandatory answers: 4%
      - Tiers 1 + 2 are the test priorities
      - Course AI platform for learning; no AI in tests
    ],
  )

  #v(0.8em)
  #align(center)[*Use the new method to learn how to learn effectively.*]
]

#slide(title: "Questions?")[
  #set text(size: 32pt)

  #v(2em)
  #align(center)[
    #rect(
      width: 84%,
      fill: rgb("#f8fafc"),
      stroke: rgb("#cbd5e1") + 0.8pt,
      radius: 8pt,
      inset: (x: 18pt, y: 13pt),
    )[
      #set text(size: 19pt)
      #align(center)[
        #text(style: "italic")[“一切教育本质上都是自我教育，一切学习本质上都是自学”] \
        #v(0.25em)
        #text(size: 17pt, style: "italic")[“Education is ultimately self-education, and learning is ultimately self-learning.”] \
        #v(0.55em)
        #text(size: 15pt)[— Guoping Zhou] \
        #v(0.25em)
        #text(size: 10.5pt, fill: rgb("#64748b"))[Source: https://www.sinoss.net/c/2016-03-09/524538.shtml]
      ]
    ]
  ]
  #v(0.9em)

  #set text(size: 21pt)
  #align(center)[
    Ready to start learning!
  ]
]
