#import "../templates/advanced-learning-sheet.typ": *

#let indicator(index) = $bold(1)_#index$

#let hide-solution = {
  let val = sys.inputs.at("hide-solution", default: sys.inputs.at("invert-solution", default: "true"))
  val == "true"
}

#let upside-down-answer(body) = block(
  width: 100%,
  inset: (left: 10pt, y: 4pt),
  stroke: (left: 1pt + rgb("#93c5fd")),
)[
  #if hide-solution [
    #scale(x: -100%, y: -100%)[#text(size: 9.5pt)[#body]]
  ] else [
    #text(size: 9.5pt)[#body]
  ]
]

#let pause-and-think(question, hint, answer) = block(
  width: 100%,
  fill: pause-fill,
  stroke: (left: 3pt + pause-stroke),
  inset: (left: 12pt, right: 12pt, y: 10pt),
  radius: (right: 4pt),
)[
  #text(weight: "bold", fill: pause-stroke)[Pause and Think]
  #v(4pt)
  #text(weight: "semibold")[Question:] #question
  #v(6pt)
  #text(size: 9pt, fill: luma(90))[_Hint:_ #hint]
  #v(6pt)
  #text(weight: "semibold")[Answer:]
  #upside-down-answer[#answer]
]

#let checkpoint-solution(body) = [
  #text(weight: "semibold")[Solution.]
  #upside-down-answer[#body]
]

#let practice(title, body) = block(
  width: 100%,
  fill: rgb("#fff8e1"),
  stroke: (left: 3pt + rgb("#f9a825")),
  inset: (left: 12pt, right: 12pt, y: 10pt),
  radius: (right: 4pt),
)[
  #text(weight: "bold", fill: rgb("#f57f17"))[Practice: #title]
  #v(4pt)
  #body
]

#let marking-hooks(body) = if not hide-solution {
  block(
    width: 100%,
    fill: rgb("#fff7ed"),
    stroke: (left: 2pt + rgb("#ea580c")),
    inset: (left: 10pt, right: 10pt, y: 6pt),
    radius: (right: 3pt),
  )[
    #text(weight: "bold", fill: rgb("#c2410c"))[Marking hooks.] #body
  ]
}

#let capability-checkpoint(title, qids) = block(
  width: 100%,
  fill: rgb("#eef7ff"),
  stroke: 1.2pt + accent-color,
  inset: 12pt,
  radius: 6pt,
)[
  #text(weight: "bold", fill: accent-color)[Capability Checkpoint: #title]
  #v(4pt)
  Work the numbered questions #qids in the end-of-sheet *Checkpoint Question Bank*. They are tiered as Easy, Medium, and Hard; try them before reading the solutions.
]

#show: advanced-learning-sheet-template.with(
  week: 1,
  title: "Probability, Distributions, and Model Comparison",
  subtitle: "DSAA1001 · Three-tier learning sheet",
  style: "explorative",
)

#challenge-box[
  *Opening diagnostic challenge.* A campus lunch operations team must decide before 11:30 how many meals, couriers, and pickup counters to prepare. The forecast says rain or no rain; a promotion may be on or off; the app gives an early, noisy demand signal. Later we will observe true demand, late deliveries, delay times, and complaints.

  Before a statement like “30% chance of high demand” can guide staffing, what must the team write down? Name the possible situations or quantities that matter, and say what would make the 30% number meaningful.
]

= Reading contract and capabilities

#week-intro(
  id: "week-1-intro",
  objectives: [
    - construct and critique probability spaces;
    - distinguish outcomes, events, random variables, values, and distributions;
    - read PMFs, PDFs, CDFs, joint laws, marginal laws, and conditional laws;
    - use conditioning, product rules, sum rules, and Bayes' rule;
    - transform random variables and simulate by inverse transform;
    - manipulate Gaussian models, sums, expectations, and variances;
    - use entropy and KL divergence to compare predictive models and inform decisions.
  ],
)[
  *Backbone question.* How do we represent uncertainty with quantities that we can calculate, update after observing information, simulate, and compare with data?

  *Running example.* A campus lunch operations team chooses staffing, meal preparation, and courier allocation before the true rush is known. They observe weather forecast $W$, promotion status $K$, early app signal $Y$, and later outcomes: true demand $D$, lateness count $L$, delay time $T$, and complaints $C$. They compare candidate demand models $P$ and $Q$ before deploying decisions.

  A *distribution* is a table, curve, or rule that tells us how probability is assigned to values.
]

#breadcrumb-prompt(action: [Write your starting rule of thumb])[
  In one sentence, write how you currently handle an uncertain decision such as staffing for lunch. At the end of the sheet, revise it into a sequence of modeling steps.
]
- *Tier 1: fast path.* Operational ideas you should be able to use immediately.
- *Tier 2: formal machinery.* Definitions, theorems, and formulas that make the fast path reliable.
- *Tier 3: extension and application.* Construct, compare, and apply Tier 2 ideas in less routine problems.

#pause-and-think[
  When you first see a problem statement that says “random” or “uncertain,” what is your default approach?
][
  For the lunch team example, would you start by listing possible order counts, or would you immediately reach for a probability distribution formula?
][
  A robust approach starts by defining what could happen and what is observed. Formulas come after the modeling objects are clear.
]

= 1. Probability spaces and granularity

A probability model is only useful after we decide what the model is allowed to talk about. For the lunch team, the first move is not a formula; it is deciding which possible day/order states must be distinguished for staffing, stockout, and delivery decisions.

== Tier 1: the model begins with outcomes

A probability model has three types of ingredients:
- *outcomes* (individual elements): the mutually exclusive possible results; we write $Omega$ for the set of all outcomes—this complete list is called the *sample space* (think of it as the answer to "what could happen?");
- *events* (sets): collections of outcomes that represent questions; for example, ${"late"}$ represents "is the order late?";
- *probabilities* (a function): a rule $P$ that assigns a number between 0 and 1 to each event; we can also write $P(omega)$ for the probability of a single outcome $omega$, which formally means $P({omega})$. We write $\{omega\}$ with curly braces because $P$ technically assigns probability to sets (events), not individual outcomes directly.

For one order, $Omega = {"late", "on time"}$ may be enough if we only care about punctuality. If weather matters, refine to $Omega = {("late","rain"), ("on time","rain"), ("late","dry"), ("on time","dry")}$. An event like $A = {("late","rain"), ("late","dry")}$ represents "the order is late, regardless of weather." If delay time matters, use an outcome that contains a time value, or define a random variable (introduced shortly) on top of a richer outcome space.

#margin-note[
  Kolmogorov's 1933 axioms (fundamental assumptions that define how probability must behave) made probability a theory of event sets, not just gambling arithmetic. This is why “what is an event?” matters.
]

The sample space should be *collectively exhaustive* (nothing is missing), *mutually exclusive* (outcomes can't overlap), and at the *right granularity* (appropriate detail level) for the decision. For example, in a coin toss: collectively exhaustive means listing both H and T; mutually exclusive means a single toss cannot be both H and T; right granularity means we don't need the coin's exact rotation angle.

*Sample-space warning.* For a coin toss, $Omega = {"H", "T", "HT"}$ mixes one-toss and two-toss outcomes, so outcomes are not mutually exclusive at one granularity. $Omega = {"H"}$ is not exhaustive. For campus demand, listing every microscopic weather and app-server state may be overspecified: it tracks details that do not change the decision.

== Tier 2: probability space

#definition[
  A *probability space* is a triple $(Omega, cal(A), P)$ where $Omega$ is the sample space, $cal(A)$ is the *event family* (a collection of subsets of $Omega$ that we assign probabilities to; we write $cal(A)$ to represent this family of events), and $P: cal(A) -> [0,1]$ (meaning "$P$ is a function that takes events from $cal(A)$ as input and outputs numbers between 0 and 1") satisfies:#footnote[In a fully formal treatment, $cal(A)$ has additional technical conditions; we defer those conditions here.]
  $ P(A) >= 0, quad P(Omega)=1, quad P(union_i A_i)=sum_i P(A_i) $
  for countably many#footnote[*Countably many* means either finitely many or indexed by natural numbers $i=1,2,3,...$. In practice, this includes all finite and many infinite cases you'll encounter.] disjoint events $A_i$ (disjoint means no outcome belongs to more than one event—they don't overlap), where $union.big_i A_i$ means "the union of all events $A_1, A_2, A_3, ...$" (all outcomes that belong to at least one $A_i$).
]

For finite $Omega$, $cal(A)$ is often the power set of $Omega$. For continuous spaces, such as the needle-in-a-square example $Omega = {(x,y) in RR^2: 0 <= x <= 1, 0 <= y <= 1}$, individual points have probability 0.#footnote[This intuition assumes a non-atomic continuous model; mixed distributions can also have point masses.] Why? Because there are infinitely many points, and if each had positive probability, the total would exceed 1. To ask meaningful probability questions, we work with events that are regions (e.g., "does the needle land in the left half?").

*Conditional probability* restricts attention to outcomes where some event $B$ occurred, then renormalizes (rescales so probabilities sum to 1): $P(A|B) = P(A inter B)/P(B)$ for $P(B)>0$. Intuitively, $P(A|B)$ asks "what fraction of $B$-worlds also satisfy $A$?" (Full treatment in Section 4.)

#lemma[
  For a fixed event $B$ with $P(B)>0$, the conditional probability function $P( dot | B)$ is itself a probability function on events.
]

#proof[
  Nonnegativity follows from $P(A inter B) >= 0$. Normalization is $P(Omega | B)=P(B)/P(B)=1$. If $A_i$ are disjoint, then $(A_i inter B)$ are disjoint, so additivity follows after dividing by $P(B)$.
]

The probability-space definition now lets us compare what two plausible sample spaces can express.

== Tier 3: comparing two sample spaces

Consider two models of one delivery:
$ Omega_1 = {"late", "on time"}, $
$ Omega_2 = {("late","rain"), ("on time","rain"), ("late","dry"), ("on time","dry")}. $
Both are exhaustive and mutually exclusive. The question is which events their event families can contain.

In $Omega_1$, the event "late" is ${"late"}$, but "rain" cannot be expressed because weather is absent from every outcome. In $Omega_2$,
$ {("late","rain"), ("on time","rain")} $
expresses "rain," and
$ {("late","rain"), ("late","dry")} $
expresses "late." The refined space can also express "late in rain" as the singleton ${("late","rain")}$. Tier 2's event family $cal(A)$ therefore records the questions the representation makes available.

The coarser space is sufficient for a punctuality penalty. The refined space is needed to compare punctuality across weather. More detail is useful only when it supports a question or decision.

#pagebreak()
#practice[Compare representations for one decision][
  Choose campus shuttle arrival, library seat availability, or phone battery status. Then produce a four-row design brief:
  #table(
    columns: (auto, 1fr),
    table.header([*Row*], [*Required output*]),
    [1], [State the decision the model should support, such as dispatch more shuttle buses, open overflow study rooms, or send a battery warning.],
    [2], [Give a coarse sample space with 2--4 mutually exclusive outcomes.],
    [3], [Give a refined sample space that adds one extra factor, such as weather, time period, or usage intensity.],
    [4], [Write one event that both spaces can express and one event that only the refined space can express. State which space supports the decision.],
  )

  #marking-hooks[Collective exhaustiveness, mutual exclusiveness, decision relevance, and clear event notation.]

  Optional stretch: name one variable that should be a random variable rather than part of the sample space.
]

#capability-checkpoint[Probability spaces and granularity][Q1--Q3]

= 2. Random variables and induced distributions

Outcomes describe full possible worlds, but decisions usually need simpler quantities. The lunch team does not inspect every detail of a day before choosing counters; it asks for quantities such as $P(D >= 80)$, $P(L > 5)$, or expected workload. A random variable extracts such a quantity from each possible state, and its value-probabilities are what make these questions calculable.

== Tier 1: random variables are functions

A random variable is a function that maps each outcome to a number or category. We write $omega$ for a single outcome from the sample space $Omega$. For a lunch-day outcome $omega$, the notation $D(omega)$ means "apply function $D$ to outcome $omega$"; for example:
- $D(omega)$: number of lunch orders in outcome $omega$;
- $L(omega)$: number of late deliveries in outcome $omega$;
- $T(omega)$: delay time in minutes for a chosen order;
- $Y(omega)$: early noisy app demand signal;
- $C(omega)$: complaint count.

#margin-note[
  A random variable is “random” only because its input outcome is unknown. Mathematically it is an ordinary function with a probabilistic input.
]

== Tier 2: induced laws and preimages

How does a random variable get its probabilities? It *induces* (inherits or derives) them from the underlying outcome space: $P(X=x)$ equals the total probability of all outcomes $omega$ where $X(omega)=x$.

Read the next block as a definition: it names the function, its preimages, and the distribution inherited from $Omega$. The example afterward shows how to calculate with these objects in a finite case.

#definition[
  A *random variable* is a function from outcomes to a value space, with preimages that are events. In this sheet we use both categorical variables, such as $W in {"dry", "rain"}$, and real-valued variables, such as $D in RR$. Categorical variables are described by PMFs; real-valued variables may additionally have PDFs.

  Before using this notation, note that $X^{-1}(S)$ is a *preimage*: the collection of all outcomes whose $X$-value lies in $S$ (not an inverse function).

  Its *induced distribution* is
  $ P_X (S) = P(X in S) = P(X^(-1) (S)) = P({omega in Omega: X(omega) in S}). $
]

This formal definition is abstract. To see how it works in practice, consider a concrete case:

#example[
  *Induced distribution.* Let each outcome be a (weather, late-count) pair, and $omega_1 = ("dry", 0)$, $omega_2 = ("dry", 1)$, $omega_3 = ("rain", 1)$, with probabilities $P({omega_1}) = 0.5$, $P({omega_2}) = P({omega_3}) = 0.25$. Define $L$ as the number of late orders, so $L(omega_1) = 0$ and $L(omega_2) = L(omega_3) = 1$. Since "$P(L = 0)$" is shorthand for $P({omega : L(omega) = 0})$, we get $P(L = 0) = P({omega_1}) = 0.5$ and $P(L = 1) = P({omega_2, omega_3}) = 0.5$. Thus $L$ pushes the mass of $Omega$ onto its values, merging $omega_2, omega_3$ into $L = 1$.

  In the lunch model, the event “prepare for high demand” is the preimage
  $ {omega: D(omega) >= 80}. $
  If $P({omega: D(omega) >= 80})=0.30$, then the 30% comes from adding probabilities of all outcome-days where demand reaches 80.
]

The induced-distribution formula shows exactly which information a random variable retains and which distinctions it merges.

== Tier 3: what an induced distribution keeps and loses

Can two different random variables have the same distribution? Yes. The distribution records the probabilities of values, not every feature of the outcomes that produced them.

Let $Omega={"HH","HT","TH","TT"}$ with equal probabilities. Define $X=1$ when the first toss is heads and $0$ otherwise. Define $Y=1$ when the two tosses match and $0$ otherwise.
Here $X=1$ on ${"HH","HT"}$, while $Y=1$ on ${"HH","TT"}$. Using Tier 2's formula,
$ P_X ({1})=P({"HH","HT"})=1/2, $
$ P_Y ({1})=P({"HH","TT"})=1/2. $
Both $X$ and $Y$ therefore have the $"Bernoulli"(1/2)$ distribution, although their preimages of ${1}$ are different.

The common distribution keeps $P(X=0)$ and $P(X=1)$, which is enough for questions about the value alone. It does not preserve whether the value records the first toss or agreement between the tosses. The map from outcomes to values supplies that missing meaning.

#practice[Construct equal distributions from different functions][
  On the same four-outcome space, define two new indicator variables with different preimages and the same Bernoulli parameter. List each preimage of ${1}$, use $P_Z (S)=P(Z^(-1) (S))$ to compute both induced distributions, and state one event about the original tosses that cannot be recovered from either distribution alone.

  #marking-hooks[Two distinct functions, correct preimages, equal induced distributions, and a clear statement of information lost.]
]

#capability-checkpoint[Random variables and induced distributions][Q4--Q6]

= 3. Discrete distributions and PMFs

Once random variables have values, their probability rules split by the kind of value. Demand category, late/not-late, complaint count, pickup counter, and “first late order” are *discrete* (they take values you can list out, either finitely many or countably infinite), so this section handles them with PMFs. Section 5 will handle measured quantities on a continuum.

== Tier 1: probability functions for discrete values

A *discrete* random variable takes finite or countably many values (countable = can be listed as $v_1, v_2, v_3, ...$). To work with a discrete random variable $X$, we need to know how probability is assigned to its values. The *probability mass function (PMF)* is the function $p_X (x) = P(X=x)$ that gives the probability for each value $x$. The complete assignment of probabilities is called the *distribution* of $X$.

Common patterns you'll see:
- Bernoulli: one success/failure trial, e.g. “order is late.”
- Discrete uniform: each listed option is equally likely, e.g. a fair die.
- Binomial: number of successes in $n$ independent Bernoulli trials.
- Geometric: number of trials until the first success.

== Tier 2: formal definitions and specific distributions

#definition[
  A *PMF* of a discrete random variable $X$ is the function $p_X (x)=P(X=x)$ with $p_X (x)>=0$ and $sum_x p_X (x)=1$. The *support* (the set of values that can actually occur) is ${x: p_X (x)>0}$.
]

The four patterns above have these formal PMF definitions:

- $"Bernoulli"(p)$: $p_(X) (1)=p$, $p_(X) (0)=1-p$. The indicator #indicator([A]) is Bernoulli with parameter $P(A)$. For example, if $A$ is the event "rain," then #indicator([A])$=1$ when it rains and #indicator([A])$=0$ otherwise.
- Discrete uniform on ${a,a+1,...,b}$: $p_(X) (i)=1/(b-a+1)$.
- $"Binomial"(n,p)$: $p_X (k)=binom(n,k) p^k (1-p)^(n-k)$ for $k=0,...,n$, where $binom(n,k)$ is the number of ways to choose $k$ items from $n$. It requires independent trials with common success probability.
- $"Geometric"(p)$, counting trials until first success: $p_X (k)=(1-p)^(k-1)p$ for $k=1,2,...$, where $(1-p)^{k-1}$ represents $k-1$ failures before the first success.

The distributions above describe single random variables in isolation. But operational questions often involve *relationships* between variables: does demand increase when it rains? Does the number of late orders depend on the day of the week? To capture dependence, we need to model multiple random variables together.

When two discrete random variables $X$ and $Y$ can influence each other, their individual PMFs $p_X (x)$ and $p_Y (y)$ are not enough—we need their joint behavior:

#definition[
  The *joint PMF* of $X,Y$ is $p_(X,Y) (x,y)=P(X=x, Y=y)$, giving the probability that both events happen simultaneously. The *marginals* and *conditionals* are
  $ p_X (x)=sum_y p_(X,Y) (x,y), quad p_Y (y)=sum_x p_(X,Y) (x,y), $
  $ p_(X|Y) (x|y)=frac(p_(X,Y) (x,y), p_Y (y)) quad "for" p_Y (y)>0. $
]

#definition[
  Two random variables $X$ and $Y$ are *independent*, written $X perp Y$, if and only if
  $ p_(X,Y) (x,y) = p_X (x) p_Y (y) quad "for all" x,y. $
]

When independence holds, knowing $Y=y$ tells you nothing about $X$: the conditional distribution $p_(X|Y) (x|y) = p_(X) (x)$ is the same as the marginal. Equivalently, $p_(Y|X) (y|x) = p_(Y) (y)$. In the lunch model, if weather and day-of-week are independent, then observing "it's raining" doesn't change your belief about whether it's Monday or Friday. If demand and weather are *not* independent, then observing rain does change your demand forecast—this dependence is exactly what joint distributions capture.

#example[
  *Campus table.* Let $D_c$ be demand category in ${1,2,3}$ and $W$ be weather in ${"dry","rain"}$, with joint probabilities:
  $ p(1,"dry")=0.20, p(2,"dry")=0.25, p(3,"dry")=0.15, p(1,"rain")=0.05, p(2,"rain")=0.15, p(3,"rain")=0.20. $
  Then $P(W="rain")=0.40$, $P(D_c=3)=0.35$, and $P(D_c=3 | W="rain")=0.20/0.40=0.50$.
]

The joint-PMF definition lets us compare independent and dependent Bernoulli trials that have identical one-trial probabilities.

== Tier 3: same marginals, different counts

Let $I_1,I_2$ be independent $"Bernoulli"(1/2)$ variables and set $N=I_1+I_2$. Tier 2's binomial formula gives
$ P(N=0)=1/4, quad P(N=1)=1/2, quad P(N=2)=1/4. $
Now let $B ~ "Bernoulli"(1/2)$ and set $J_1=B$, $J_2=B$, so the trials always agree. Each $J_i$ still has marginal probabilities $P(J_i=1)=P(J_i=0)=1/2$, but for $M=J_1+J_2$,
$ P(M=0)=1/2, quad P(M=1)=0, quad P(M=2)=1/2. $

The marginal Bernoulli probabilities do not determine the count distribution. Independence is the additional assumption that produces the binomial PMF; making successes and failures occur together moves probability toward the two extreme counts in this example.

#practice[Compare two Bernoulli-trial models][
  For two trials with $P(I_1=1)=P(I_2=1)=0.2$, construct (a) an independent joint PMF and (b) a dependent joint PMF with the same marginals. Compute the PMF of the count in each model and identify which count is binomial.

  #marking-hooks[Valid joint PMFs, matching marginals, correct count PMFs, and explicit use of independence.]
]

#capability-checkpoint[Discrete distributions and PMFs][Q7--Q9]

= 4. Conditioning, product/sum rules, and Bayes

Conditioning is not only a story about time passing. It means changing the reference set or using partial information: among rainy days, among high-signal days, or among explanations that could have produced the observed app signal. This section links tables, densities, and hidden-state explanations through the same renormalization logic.

A useful update pipeline is:
- *prior*: what you believe before the new observation;
- *observation* or *evidence*: the data point or event you just saw;
- *likelihood*: how compatible each candidate explanation is with that observation;
- *evidence*: the overall probability of the observation across all explanations, used to normalize;
- *posterior*: the updated belief after conditioning on the observation.

Here, the *likelihood* is a function of the candidate explanation evaluated at the observed data, while the *evidence* is the normalizing total across all explanations. The *prior* and *posterior* are probability distributions before and after the update.

Bayes' rule gives three steps: *prior -> observation -> posterior*. If more data arrives later, the posterior from one step becomes the prior for the next step: prior -> observation_1 -> posterior_1 -> observation_2 -> posterior_2.

== Tier 1: conditioning changes the reference population

Conditioning means: restrict attention to worlds where the evidence occurred, then renormalize. In the delivery example, $P("late"|"rain")$ is not “late and rain” but “late among rainy cases.” This is the intuition behind the formula $P(A|B) = P(A inter B)/P(B)$ from Section 1.

A Bayes update is the same idea with hidden causes: start from a *prior* belief about each cause, see an *observation* or *evidence* $y$, score each cause by its *likelihood* $P(y|"cause")$ or $f(y|"cause")$, divide by the total *evidence* $P(y)$ or $f(y)$, and obtain the *posterior*. In symbols,
  $ "prior" times "likelihood" / "evidence" = "posterior" $

If new evidence arrives later, repeat the same pipeline: the posterior after one observation becomes the prior for the next observation. That is why Bayesian updating naturally forms a chain of continuations rather than a one-shot calculation.

#margin-note[
  Base-rate neglect (ignoring how common the cause is before seeing evidence) is a recurring human error: people often focus on likelihood and forget the prior frequency of the cause.
]

== Tier 2: rules for updating and marginalizing

#definition[
  For events $A,B$ with $P(B)>0$,
  $ P(A|B)=P(A inter B)/P(B). $
]

#theorem[
  *Product rule and chain rule.*
  $ p_(X,Y) (x,y)=p_X (x)p_(Y|X) (y|x)=p_Y (y)p_(X|Y) (x|y). $
  More generally, for $d$ variables $X_1, ..., X_d$:
  $ p(x_1,...,x_d)=p(x_1) p(x_2|x_1) dots p(x_d|x_1,...,x_(d-1)). $
  Here $p$ is shorthand for the appropriate joint or conditional distribution at each step.#footnote[The conditional factors are used only at conditioning values where they are defined. For continuous variables, conditional densities are defined up to probability-zero exceptions.]
]

#theorem[
  *Sum rule / marginalization.* The marginal distribution of $X$ can be recovered from the joint distribution $p_(X,Y)$ by summing (or integrating) over all values of $Y$:

  Discrete: $p_X (x)=sum_y p_(X,Y) (x,y)$.
  Continuous: $f_X (x)=integral f_(X,Y) (x,y) dif y$.

  This shows that the joint distribution contains complete information about each individual variable's distribution.
]

#theorem[
  *Bayes' rule.* If $X$ is the cause/state and $Y$ is the result/noisy measurement, then
  $ p_(X|Y) (x|y) = (p_X (x) p_(Y|X) (y|x)) / (p_Y (y)), quad p_Y (y)=sum_(x') p_(X) (x') p_(Y|X) (y|x') $
  in the discrete case, and
  $ f_(X|Y) (x|y) = (f_X (x) f_(Y|X) (y|x)) / (f_Y (y)), quad f_Y (y)=integral f_X (x') f_(Y|X) (y|x') dif x' $
  in the continuous case.
]

#example[
  *Mixed case (discrete-continuous Bayes).* Let $K in {0,1}$ denote “no promotion/promotion” and $Y$ be continuous measured demand. After observing $Y=y$, we are not just moving forward in time; we are comparing which hidden explanation makes that observation more plausible:
  $ p_(K|Y) (k|y)= (p_K (k) f_(Y|K) (y|k)) / (sum_(k') p_K (k') f_(Y|K) (y|k')). $
  The denominator is evidence: all explanations of the observed demand measurement.
]

Bayes' rule also shows separately how the prior and likelihood change the posterior.

== Tier 3: how the prior and likelihood affect the posterior

For two states, *odds* convert probability $p$ to $p/(1-p)$. Bayes' rule can then be written
$ "posterior odds" = "prior odds" times "likelihood ratio", $
where the likelihood ratio compares how likely the same observation is under the two states.

Let $K=1$ mean promotion and $K=0$ mean no promotion. At an observed signal $y$, suppose
$ f_(Y|K) (y|1)=0.08, quad f_(Y|K) (y|0)=0.02. $
The likelihood ratio is $0.08/0.02=4$. Holding these likelihoods fixed:
#table(
  columns: (auto, auto, auto, auto),
  table.header([*Prior*], [*Prior odds*], [*Posterior odds*], [*Posterior*]),
  [$0.10$], [$1/9$], [$4/9$], [$4/13 approx 0.308$],
  [$0.30$], [$3/7$], [$12/7$], [$12/19 approx 0.632$],
  [$0.60$], [$3/2$], [$6$], [$6/7 approx 0.857$],
)

The observation multiplies the odds by the same factor of 4 in every row, but the posterior still depends on the prior. Likelihood evidence changes belief; it does not erase the starting prevalence.

#practice[Posterior sensitivity table][
  Keep likelihoods $0.08$ and $0.02$ fixed. Add rows for priors $0.05$, $0.50$, and $0.80$, compute prior odds, posterior odds, and posterior probability, then state how a fixed likelihood ratio acts on different priors.

  Check one row using the Tier 2 denominator formula:
  #table(
    columns: (auto, 1fr),
    table.header([*Row*], [*Required output*]),
    [1], [Write $P(K=1)f(y|K=1)+P(K=0)f(y|K=0)$.],
    [2], [Divide the promotion term by that evidence and compare it with the odds result.],
  )

  #marking-hooks[Correct odds conversion, fixed likelihood ratio, correct posterior values, and agreement with the denominator form.]
]

#capability-checkpoint[Conditioning and Bayes][Q10--Q12]

= 5. Continuous distributions, PDFs, and CDFs

Section 3 handled listed or countable values. The other half of the Week 1 split is measurement on a continuum: delay time $T$, early app signal $Y$, and satisfaction score $S$. For these variables, probability lives in intervals and regions, not at exact points.

== Tier 1: density is not point probability

For continuous delay time $T$, $P(T=3.1)=0$ under ordinary density models, but $P(3 <= T <= 4)$ can be positive. Why? The real line is *uncountable*—you cannot list all real numbers in any interval. Unlike discrete distributions where we sum over countably many values, continuous distributions assign probability to intervals, not points. A single point has zero "width" on the real line, so it carries zero probability. A PDF gives the probability density at a point: the rate at which probability accumulates in an infinitesimal interval around that point.

#margin-note[
  A PDF can be larger than 1. This surprises many learners: density is NOT probability. Only area must be between 0 and 1. Example: uniform on $[0,0.1]$ has density height 10, but the area (probability) is $10 times 0.1 = 1$.
]

== Tier 2: PDF, CDF, CCDF, joint laws

Read this section in two stages: the PDF, CDF, and joint density blocks define the objects; the integration, differentiation, and marginalization formulas are calculation rules for using them.

#definition[
  A continuous random variable $X$ has PDF $f_X$ if
  $ P(X in B)=integral_B f_X (x) dif x, quad f_X (x)>=0, quad integral_(-infinity)^infinity f_X (x) dif x = 1, $
  where $integral_B$ means "integrate over all $x$ in region $B$".
]

Interval probabilities are $P(a <= X <= b)=integral_a^b f_X (x) dif x$. A density may be greater than 1; areas, not heights, are probabilities.

#definition[
  The *CDF* is $F_X (x)=P(X<=x)$. For discrete variables, $F_X (x)=sum_(k<=x) p_X (k)$. For continuous variables, $F_X (x)=integral_(-infinity)^x f_X (t) dif t$. The *CCDF* (complementary CDF) is $P(X>x)=1-F_X (x)$ for every $x$.
]

CDF properties: nondecreasing (never goes down as $x$ increases), right-continuous (no downward jumps when approaching from the right), tends to 0 as $x -> -infinity$, and tends to 1 as $x -> infinity$.

For continuous random variables with differentiable CDF, the PDF and CDF are related by differentiation and integration: $f_X (x) = (dif F_X (x))/(dif x)$ and $F_X (x) = integral_(-infinity)^x f_X (t) dif t$. This makes them dual representations of the same distribution.

#definition[
  Jointly continuous variables have joint PDF $f_(X,Y)$ satisfying
  $ P((X,Y) in B)=integral integral_B f_(X,Y) (x,y) dif x dif y. $
  Marginals and conditionals are
  $ f_X (x)=integral f_(X,Y) (x,y) dif y, quad f_(X|Y) (x|y)=frac(f_(X,Y) (x,y), f_Y (y)) $
  when $f_Y (y)>0$.
]

The joint CDF is $F_(X,Y) (x,y)=P(X<=x,Y<=y)$ and, when differentiable,
$ f_(X,Y) (x,y)= (partial^2 F_(X,Y) (x,y))/(partial x partial y), $
where $(partial^2)/(partial x partial y)$ means "differentiate once with respect to each variable" (requires calculus).

The PDF and CDF formulas provide two representations of the same interval probability.

== Tier 3: one probability from a PDF and a CDF

*Density warning.* If $f_T (5)=0.3$, it does not mean the probability of exactly 5 minutes delay is 0.3. It means a short interval around 5 minutes has probability approximately $0.3 times "interval length"$.

Let $T$ have density $f_T (t)=2t$ for $0 <= t <= 1$. Integrating from Tier 2 gives the CDF $F_T (t)=t^2$ on this interval. Now compute the same probability two ways:
$ P(0.5 <= T <= 1)=integral_0.5^1 2t dif t=1-0.25=0.75, $
$ P(0.5 <= T <= 1)=F_T (1)-F_T (0.5)=1-0.25=0.75. $
The PDF accumulates local density across the interval; the CDF has already accumulated it up to each endpoint. They agree because the CDF is the integral of the PDF.

#practice[Verify a tail probability two ways][
  For the same $T$, compute $P(T>0.6)$ by integrating the PDF and by using $1-F_T (0.6)$. Then explain in one sentence why $f_T (0.6)$ is not either answer.

  #marking-hooks[Two correct calculations, equal results, and a correct density-versus-probability distinction.]
]

#capability-checkpoint[Continuous distributions, PDFs, and CDFs][Q13--Q15]

= 6. Expectation, variance, and indicator variables

Distributions tell you what values are possible and how likely they are. Many calculations need numerical summaries such as average delay or variability in demand. This section introduces expectation (probability-weighted average), variance (spread around the mean), and indicator variables (numerical representations of events).

== Tier 1: expectation is a probability-weighted average

If you roll a fair die, the outcomes ${1,2,3,4,5,6}$ each occur with probability $1/6$. The average outcome over many rolls is
$ 1 dot 1/6 + 2 dot 1/6 + 3 dot 1/6 + 4 dot 1/6 + 5 dot 1/6 + 6 dot 1/6 = 3.5. $
This is the *expectation* of the die roll: the long-run average value, weighted by probability.

For the campus lunch team, if delivery delay $T$ has PDF $f_T (t)$, the expected delay is not just "pick a typical value"—it's the probability-weighted integral over all possible delays. Expectation answers: if we repeated this process many times, what would the average outcome be?

== Tier 2: definitions and properties

#definition[
  The *expectation* (or *expected value* or *mean*) of a function $g(X)$ is:

  Discrete: $E[g(X)] = sum_x g(x) p_X (x)$, summing over all possible values $x$.

  Continuous: $E[g(X)] = integral_(-infinity)^infinity g(x) f_X (x) dif x$.

  When $g(X) = X$ itself, we get the mean $mu = E[X]$. When $g(X) = (X - mu)^2$, we get variance (defined below).
]

For jointly distributed variables,
$ E[g(X,Y)] = cases(
  sum_x sum_y g(x,y) p_(X,Y) (x,y) & quad "(discrete)",
  integral integral g(x,y) f_(X,Y) (x,y) dif x dif y & quad "(continuous)"
) $

#theorem[
  *Linearity of expectation.* Assume $X$ and $Y$ are integrable, meaning $E[abs(X)] < infinity$ and $E[abs(Y)] < infinity$. Then, for any constants $a,b,c$,
  $ E[a X + b Y + c] = a E[X] + b E[Y] + c. $
  This holds *regardless of whether $X$ and $Y$ are independent*. Expectation is always linear.
]

#definition[
  The *variance* of $X$ measures spread around the mean:
  $ "Var"(X) = E[(X - E[X])^2] = E[X^2] - (E[X])^2. $
  The *standard deviation* is $sigma_X = sqrt("Var"(X))$.

  Properties:
  - $"Var"(a X + b) = a^2 "Var"(X)$ (shifting by $b$ doesn't change spread; scaling by $a$ scales variance by $a^2$).
  - $"Var"(X + Y) = "Var"(X) + "Var"(Y) + 2 "Cov"(X,Y)$, where covariance is defined below.
]

#definition[
  An *indicator variable* #indicator([A]) equals 1 if event $A$ occurs and 0 otherwise. Key property:
  $ E[#indicator([A])] = 1 dot P(A) + 0 dot P(overline(A)) = P(A). $
  The indicator variable #indicator([A]) has exactly the $"Bernoulli"(P(A))$ distribution.#footnote[The notation $X =_d Y$ means that $X$ and $Y$ are equal in distribution: they have the same probability distribution even though they need not be the same random variable.]
]

Indicators let you turn event probabilities into expectations. Example: if $A$ is "order arrives late," then let $A_i$ be the event that the $i$-th delivery is late. Then the expected number of late orders in $n$ deliveries is $E[1_(A_1) + dots + 1_(A_n)]$, and by linearity this equals $E[1_(A_1)] + dots + E[1_(A_n)] = P(A_1) + dots + P(A_n)$.

#definition[
  The *covariance* of $X$ and $Y$ measures how they vary together:
  $ "Cov"(X,Y) = E[(X - E[X])(Y - E[Y])] = E[X Y] - E[X] E[Y]. $

  Properties:
  - If $X$ and $Y$ are independent, then $E[X Y] = E[X] E[Y]$, so $"Cov"(X,Y) = 0$.
  - Positive covariance: $X$ and $Y$ tend to increase together.
  - Negative covariance: when $X$ increases, $Y$ tends to decrease.
  - Zero covariance does not imply independence (see margin note in Section 9).
]

#theorem[
  *Law of total expectation (tower property).* If $X$ is integrable, then for any random variable $Y$,
  $ E[X] = E[E[X | Y]]. $

  This says: to compute the overall average of $X$, you can first average within each value of $Y$, then average those conditional averages over all values of $Y$.

  Discrete version: $E[X] = sum_y E[X | Y=y] P(Y=y)$.

  Continuous version: $E[X] = integral E[X | Y=y] f_Y (y) dif y$.
]

#margin-note[
  The law of total expectation is also called the "tower property" because you can condition on a sequence of variables: $E[X] = E[E[E[X|Y]|Z]]$. Each layer "averages out" one variable.
]

#example[
  Let $D$ be demand category (1, 2, or 3) and $T$ be delivery delay time. If $E[T | D=1] = 5$, $E[T | D=2] = 8$, $E[T | D=3] = 12$, and $P(D=1)=0.5$, $P(D=2)=0.3$, $P(D=3)=0.2$, then
  $ E[T] = 5 dot 0.5 + 8 dot 0.3 + 12 dot 0.2 = 2.5 + 2.4 + 2.4 = 7.3. $
]

Indicators and conditional expectation give two useful designs for the same expected-count calculation.

== Tier 3: two routes to one expected count

Suppose there are 20 orders. Each order is late with probability $0.10$ on a dry day and $0.30$ on a rainy day, while $P(W="rain")=0.40$. What is the expected number of late orders?

First use indicators. Let $I_i$ indicate that order $i$ is late and $N=sum_(i=1)^20 I_i$. The unconditional late probability is
$ P(I_i=1)=0.60 dot 0.10+0.40 dot 0.30=0.18. $
By linearity,
$ E[N]=sum_(i=1)^20 E[I_i]=20 dot 0.18=3.6. $

Now condition on weather. The conditional expected counts are $E[N|W="dry"]=20 dot 0.10=2$ and $E[N|W="rain"]=20 dot 0.30=6$. The tower property gives
$ E[N]=0.60 dot 2+0.40 dot 6=3.6. $
The indicator route builds the total from orders; the conditional route builds it from weather groups. They agree because both are applications of Tier 2's expectation rules.

For variance, dependence still matters:
$ "Var"(N)=sum_i "Var"(I_i)+2 sum_(i<j) "Cov"(I_i,I_j). $
Orders that share the same weather can be positively related, so the expectation calculation alone does not justify dropping covariance.

#practice[Design two expectation calculations][
  Repeat both routes for 30 orders when $P(W="rain")=0.25$, the dry-day late probability is $0.08$, and the rainy-day late probability is $0.20$. State why neither expected-count route requires the orders to be independent.

  #marking-hooks[Correct indicators, correct conditional means, matching total expectations, and a separate covariance warning.]
]

#capability-checkpoint[Expectation, variance, and indicators][Q16--Q18]

= 7. Gaussian toolkit

The Gaussian toolkit helps the lunch team model noisy measurements and heterogeneous days without inventing every formula from scratch. App measurement error may be many small effects; ordinary and promotion days may require mixtures; nonnegative, skewed delays warn us when Gaussian convenience is the wrong shape.

== Tier 1: why Gaussian appears everywhere

The Gaussian is useful because total noise from combining many small independent or nearly-independent random effects is often modeled as Gaussian, and affine transformations of Gaussian variables remain Gaussian. Sums of independent Gaussian variables are Gaussian; more generally, any linear combination of a jointly Gaussian vector is Gaussian. In the campus model, noisy demand measurement might be approximated by $Y = D + epsilon$ with Gaussian measurement noise $epsilon$.

#margin-note[
  Gaussian “normality” is partly justified by the Central Limit Theorem and partly chosen for mathematical convenience. Always ask: aggregation mechanism, measurement noise, or just convenience?
]

== Tier 2: operational facts

#definition[
  We write $X ~ cal(N)(0,1)$ to mean “$X$ has a normal distribution with mean 0 and variance 1.”

  Standard normal: $X ~ cal(N)(0,1)$ has
  $ f_X (x)=1/sqrt(2 pi) exp(-x^2/2). $
  General normal: $X ~ cal(N)(mu, sigma^2)$ has
  $ f_X (x)=1/(sigma sqrt(2 pi)) exp(-(x-mu)^2/(2 sigma^2)). $
]

#example[
  *Standardization.* If $X ~ cal(N)(mu,sigma^2)$, then $Z=(X-mu)/sigma ~ cal(N)(0,1)$.
]

#theorem[
  If $X ~ cal(N)(mu_X, Sigma_X)$ with positive semidefinite covariance (a covariance matrix where all variances are non-negative—technical detail for multivariate cases) and $Y=A X+b$, then
  $ Y ~ cal(N)(A mu_X+b, A Sigma_X A^T). $ If the covariance is singular, interpret this as a degenerate Gaussian on a lower-dimensional affine subspace (meaning the distribution is confined to a line or plane in higher-dimensional space—this is an edge case you can skip on first reading).
]

#margin-note[
  $Sigma_(X Y)$ is cross-covariance (measures how $X$ and $Y$ vary together): in one dimension it is just $"Cov"(X,Y)$. In block matrices it records how components of $X$ co-vary with components of $Y$.
]

#theorem[
  Marginals and conditionals of a jointly Gaussian vector are Gaussian. If the block covariance $Sigma_Y$ is invertible, then for
  $ mat(X;Y) ~ cal(N)(mat(mu_X;mu_Y), mat(Sigma_X, Sigma_(X Y); Sigma_(Y X), Sigma_Y)) $,
  $ X|Y=y ~ cal(N)(mu_X + Sigma_(X Y) Sigma_Y^(-1) (y-mu_Y), Sigma_X - Sigma_(X Y) Sigma_Y^(-1) Sigma_(Y X)). $
]


#lemma[
  The product of two Gaussian *densities* is proportional to a Gaussian density. If $f_i (x)=cal(N)(x|mu_i,nu_i)$, then
  $ f_0 (x) f_1 (x) prop cal(N)(x | (nu_1 mu_0 + nu_0 mu_1)/(nu_0+nu_1), (nu_0 nu_1)/(nu_0+nu_1)). $
]

*Distinguish two claims.* “The product of Gaussian densities is Gaussian up to rescaling” is not the same as “the product $X Y$ of two Gaussian random variables is Gaussian.” The latter is generally false.

#example[
  *Mixture of two Gaussian densities.* If $Z$ has density $f(z)=alpha f_1 (z)+(1-alpha)f_2 (z)$ where $f_i$ are $cal(N)(mu_i,sigma_i^2)$ densities, then
  $ E[Z]=alpha mu_1+(1-alpha)mu_2, $
  $ "Var"(Z)=alpha sigma_1^2+(1-alpha)sigma_2^2 + alpha mu_1^2+(1-alpha)mu_2^2 - (alpha mu_1+(1-alpha)mu_2)^2. $
]

The affine and mixture formulas can be combined to build a two-group model and summarize its overall mean and variance.

== Tier 3: building a model from Gaussian components

Let $B ~ "Bernoulli"(0.25)$ indicate a promotion day. Model demand $X$ by
$ X|B=0 ~ cal(N)(70,64), quad X|B=1 ~ cal(N)(110,144). $
Suppose operational workload is $Y=1.1 X+5$.

Tier 2's affine rule gives
$ Y|B=0 ~ cal(N)(82,77.44), quad Y|B=1 ~ cal(N)(126,174.24). $
Using the mixture formula,
$ E[Y]=0.75 dot 82+0.25 dot 126=93. $
The within-group part of the variance is
$ 0.75 dot 77.44+0.25 dot 174.24=101.64, $
and the between-group part is
$ 0.75(82-93)^2+0.25(126-93)^2=363. $
Hence $"Var"(Y)=464.64$.

A single Gaussian $cal(N)(93,464.64)$ matches these two summaries, but it represents one population. The mixture also represents ordinary and promotion regimes, including their different centers and spreads.

#practice[Construct and summarize a two-group model][
  Choose a group probability and two Gaussian component models, then apply an affine transformation $Y=a X+b$. Compute both conditional distributions, the mixture mean, the within-group variance, and the between-group variance. State what the mixture represents that a single Gaussian with the same mean and variance does not.

  #marking-hooks[Correct affine means and variances, correct mixture calculation, and a clear representation comparison.]
]

#capability-checkpoint[Gaussian toolkit][Q19--Q21]

= 8. Transformations and inverse-transform sampling

After building probability rules, the lunch team often needs derived quantities: convert delay into a penalty, demand into workload, or a fitted CDF into simulated scenarios before choosing staff. Transformations turn raw variables into operational quantities, and inverse-transform sampling provides a principled way to generate random samples for verification and stress-testing.

== Tier 1: transform distributions through events

To find the distribution of $Y=g(X)$, start with events: $F_Y (y)=P(Y<=y)=P(g(X)<=y)$. Then differentiate if a PDF exists.

#example[
  If $f_X (x)=3x^2$ for $0<=x<=1$ and $Y=X^2$, then for $0<=y<=1$,
  $ F_Y (y)=P(X^2<=y)=P(X<=sqrt(y))=integral_0^(sqrt(y)) 3t^2 dif t = y^(3/2), $
  so $f_Y (y)= (3/2) sqrt(y)$.
]

== Tier 2: change of variables and inverse sampling

In the next theorem, one-to-one differentiability is the assumption, the displayed density formula is the calculation rule, and the proof explains why that rule works.

#theorem[
  *Change of variables.* If $Y=U(X)$ where $U$ is differentiable and one-to-one, then
  $ f_Y (y)= f_X (U^(-1) (y)) abs(d/(d y) U^(-1) (y)). $

  *Intuition:* Probability is conserved under transformation, so $f_Y (y) dif y = f_X (x) dif x$ where $x = U^(-1) (y)$. The absolute derivative $abs(dif x / dif y)$ accounts for how the transformation stretches or compresses intervals.

  *Proof:* Assume $U$ is strictly increasing. Then $F_Y (y) = P(Y <= y) = P(U(X) <= y) = P(X <= U^(-1) (y)) = F_X (U^(-1) (y))$. Differentiate with respect to $y$ using the chain rule: $f_Y (y) = f_X (U^(-1) (y)) dot (d U^(-1) (y))/(d y)$. For decreasing $U$, the event $U(X) <= y$ becomes $X >= U^(-1) (y)$, so $F_Y (y) = 1 - F_X (U^(-1) (y))$, and differentiating yields the negative derivative. The absolute value handles both cases.
]

For non-one-to-one transformations, split into branches. For $Y=X^2$, values $x=sqrt(y)$ and $x=-sqrt(y)$ may both contribute if the support contains both.

#theorem[
  *Probability integral transform.* If $X$ has continuous strictly increasing CDF $F$, then $U=F(X)$ is uniform on $[0,1]$. Conversely, if $U ~ "Uniform"(0,1)$, then $F^(-1) (U)$ has CDF $F$. For non-strict CDFs, use the generalized inverse $F^(-1) (u)=inf {x: F(x)>=u}$.
]

#margin-note[
  Inverse transform sampling turns a uniform random number generator into a distribution-specific generator. The hard part is often computing or approximating $F^(-1)$.
]

#example[
  *Exponential inverse transform.* For $F(x)=1-exp(-lambda x)$ on $x>=0$, solve $u=1-exp(-lambda x)$:
  $ x = - ln(1-u)/lambda. $
  Thus $Y=-ln(1-U)/lambda$ is exponential with rate $lambda$.
]

*Simulation workflow.* Once you derive a transformation formula, simulation provides verification before trusting it for decisions:
1. Use the formula to generate random samples (e.g., 10,000 exponential values)
2. Compute sample statistics (mean, variance) from the simulated data
3. Compare to theoretical values (for exponential: mean = $1/lambda$, variance = $1/lambda^2$)
4. If they match → formula and code are correct. If not → debug before using the model.

Example: The exponential inverse transform $Y=-ln(1-U)/lambda$ should produce samples with mean $approx 1/lambda$ and variance $approx 1/lambda^2$:

#pythoncode[
```python
import numpy as np
rng = np.random.default_rng(1001)
u = rng.uniform(size=10_000)
lam = 2.0
samples = -np.log1p(-u) / lam
print(samples.mean(), samples.var())  # about 1/lam, 1/lam**2
```
]

Simulation can check the CDF and density obtained from a Tier 2 transformation formula.

== Tier 3: checking a transformation by simulation

Let $X$ have density $f_X (x)=3x^2$ on $[0,1]$ and define $Y=X^2$. What should a simulation of $Y$ reproduce?

Tier 2's CDF method gives, for $0 <= y <= 1$,
$ F_Y (y)=P(X^2<=y)=F_X (sqrt(y))=y^(3/2), $
so $f_Y (y)=3/2 sqrt(y)$. It also gives
$ E[Y]=E[X^2]=integral_0^1 x^2 (3x^2) dif x=3/5, $
and $P(Y<=0.25)=0.25^(3/2)=0.125$.

Inverse-transform sampling uses $X=U^(1/3)$ for $U ~ "Uniform"(0,1)$, followed by $Y=X^2$. A large simulation should therefore have mean near $0.6$, about $12.5%$ of values at or below $0.25$, and a histogram shaped like $3sqrt(y)/2$.

Simulation does not prove the derivation, but agreement across a mean, a CDF value, and the density shape provides three checks of the same Tier 2 formula.

#practice[Simulate and compare][
  Generate at least 10,000 values using $U$, $X=U^(1/3)$, and $Y=X^2$. Report the sample mean, the sample fraction with $Y<=0.25$, and a histogram over $[0,1]$. Compare all three with the theoretical results above.

  #marking-hooks[Correct inverse transform, three numerical or graphical comparisons, and an explicit theory-simulation conclusion.]
]

#capability-checkpoint[Transformations and inverse-transform sampling][Q22--Q24]

= 9. Sums, convolution, and limit theorems

Real lunch operations aggregate: demand across counters, late deliveries across couriers, and complaints across service channels. Section 6 introduced expectation and variance for individual variables. This section asks what happens when you *add* random variables: what can be computed about the distribution of sums exactly (convolution), and what do the Law of Large Numbers and Central Limit Theorem tell us about averages of many variables?

== Tier 1: sums aggregate uncertainty

Total lunch demand across locations is a sum. Total delay over a route is a sum. Sometimes the whole distribution is hard; mean and variance are easier.

== Tier 2: convolution, summary statistics, and limit theorems

#theorem[
  If $X$ and $Y$ are independent and $Z=X+Y$, then
  $ p_Z (z)=sum_y p_(X) (z-y)p_Y (y) $
  in the discrete case, and
  $ f_Z (z)=integral_(-infinity)^infinity f_(X) (z-y)f_Y (y) dif y $
  in the continuous case.
]

#example[
  *Dice sum.* Two fair dice produce a triangular PMF for $Z=X+Y$ because different sums have different numbers of contributing pairs. For example, $Z=7$ can be formed by six pairs: $(1,6), (2,5), (3,4), (4,3), (5,2), (6,1)$, while $Z=2$ can only be formed by $(1,1)$.
]

#theorem[
  Linearity of expectation does not require independence:
  $ E[a X+b Y+c]=a E[X]+b E[Y]+c. $
  Variance rules:
  $ "Var"(a X+b)=a^2 "Var"(X), $
  $ "Var"(X+Y)="Var"(X)+"Var"(Y)+2 "Cov"(X,Y). $
  If $X$ and $Y$ are independent, then $"Cov"(X,Y)=0$ and variances add.
]

#margin-note[
  Independence is stronger than zero covariance. For example, let $X ~ "Uniform"(-1,1)$ and $Y=X^2$. Then $"Cov"(X,Y)=0$ by symmetry, but $X$ and $Y$ are clearly dependent. Variance additivity only needs zero covariance, but independence is a common sufficient condition.
]

=== Law of Large Numbers

The Law of Large Numbers (LLN) formalizes the intuition that sample averages converge to the true mean as the sample size grows.

#theorem[
  (Weak Law of Large Numbers) Let $X_1, X_2, dots, X_n$ be i.i.d. (independent and identically distributed) random variables with finite mean $mu = E[X_i]$ and finite variance $sigma^2 = "Var"(X_i)$. Define the sample average
  $ overline(X)_n = (X_1 + X_2 + dots + X_n)/n. $
  Then for any $epsilon > 0$,
  $ lim_(n -> infinity) P(|overline(X)_n - mu| >= epsilon) = 0. $
  Equivalently, $overline(X)_n$ converges to $mu$ in probability.
]

*Operational meaning:* If the lunch team records demand $D_1, D_2, dots, D_n$ on $n$ days (where each $D_i$ is drawn i.i.d. from the same distribution with mean $mu$), then the sample average $overline(D)_n = (D_1 + dots + D_n)/n$ will be close to $mu$ with high probability when $n$ is large. The LLN justifies using long-run averages to estimate unknown population means.

*Proof sketch.* By linearity of expectation, $E[overline(X)_n] = mu$. By independence and variance rules,
$ "Var"(overline(X)_n) = "Var"((X_1 + dots + X_n)/n) = (n sigma^2)/n^2 = sigma^2/n. $
Applying Chebyshev's inequality,
$ P(|overline(X)_n - mu| >= epsilon) <= "Var"(overline(X)_n)/epsilon^2 = sigma^2/(n epsilon^2) -> 0 quad "as" n -> infinity. $

#example[
  *Lunch demand estimation.* Suppose daily demand $D$ has mean $mu = 75$ and variance $sigma^2 = 100$. After observing $n = 25$ days, the sample average $overline(D)_(25)$ has mean 75 and variance $100/25 = 4$, so standard deviation 2. By Chebyshev, $P(|overline(D)_(25) - 75| >= 6) <= 4/36 approx 0.11$. As $n$ grows, the sample average concentrates more tightly around the true mean.
]

=== Central Limit Theorem

The Central Limit Theorem (CLT) goes further than the LLN: it describes the *shape* of the distribution of sample averages, not just convergence to the mean.

#theorem[
  (Central Limit Theorem) Let $X_1, X_2, dots, X_n$ be i.i.d. random variables with finite mean $mu$ and finite variance $sigma^2 > 0$. Define the standardized sum
  $ Z_n = (sum_(i=1)^n X_i - n mu)/(sigma sqrt(n)) = (overline(X)_n - mu)/(sigma \/ sqrt(n)). $
  Then as $n -> infinity$, the distribution of $Z_n$ converges to the standard normal distribution $cal(N)(0,1)$:
  $ lim_(n -> infinity) P(Z_n <= z) = Phi(z) = integral_(-infinity)^z (1/sqrt(2 pi)) exp(-t^2/2) dif t. $
  Equivalently, $overline(X)_n$ is approximately $cal(N)(mu, sigma^2 \/ n)$ for large $n$.
]

*Operational meaning:* Even if individual demands $D_i$ are not Gaussian (e.g., discrete categories or bounded delays), the *average* demand $overline(D)_n$ over many days behaves approximately like a Gaussian with mean $mu$ and variance $sigma^2 \/ n$. This justifies Gaussian approximations for aggregated quantities and enables normal-based confidence intervals and hypothesis tests.

#example[
  *Lunch delivery time aggregate.* Assume $T_1, dots, T_36$ are i.i.d. delivery delays, each with mean $mu = 5$ minutes and variance $sigma^2 = 9$. Their sum has mean $36 times 5 = 180$ and variance $36 times 9 = 324$, so standard deviation $sqrt(324) = 18$. By CLT, the total delay $S_(36) = sum_(i=1)^(36) T_i$ is approximately $cal(N)(180, 324)$. Thus
  $ P(S_(36) <= 200) approx Phi((200 - 180)/18) = Phi(1.11) approx 0.87. $
  The team can use this Gaussian approximation to set delivery time budgets even if individual $T_i$ is not Gaussian.
]

Tier 2 offers exact, summary, and approximate views of the same sum; comparing them shows what each calculation provides.

== Tier 3: exact and approximate calculations for a sum

Let $I_1,...,I_40$ be independent $"Bernoulli"(0.3)$ variables and let $S=sum_(i=1)^40 I_i$. We want $P(S>=16)$.

The exact route repeatedly convolves the Bernoulli PMF; equivalently, Tier 2's binomial formula gives
$ P(S>=16)=sum_(k=16)^40 binom(40,k) 0.3^k 0.7^(40-k) approx 0.115. $
This calculation provides the complete discrete distribution and an exact tail probability.

The summary route gives
$ E[S]=40 dot 0.3=12, quad "Var"(S)=40 dot 0.3 dot 0.7=8.4. $
These numbers locate the sum and describe its spread, but they do not determine the requested tail by themselves.

The CLT route approximates $S$ by $cal(N)(12,8.4)$. Using a continuity correction, which replaces the discrete threshold $S>=16$ by the continuous threshold $15.5$,
$ P(S>=16) approx 1-Phi((15.5-12)/sqrt(8.4)) approx 0.114. $
This route is quick and close here, while the exact binomial sum remains the reference. The approximation can be poor when the number of trials is small or the success probability is very close to 0 or 1.

#practice[Compare three calculations for one sum][
  Repeat the exact binomial tail, mean/variance, and continuity-corrected CLT approximation for $S ~ "Binomial"(60,0.4)$ and the event $S>=30$. Explain in one sentence what each method contributes.

  #marking-hooks[Correct exact expression, correct moments, correct standardized threshold, and a clear comparison of outputs.]
]

#capability-checkpoint[Sums, limit theorems, and dependence][Q25--Q27]

= 10. Entropy, KL divergence, and decisions

The final step is model comparison. Before deploying a staffing rule, the team may compare two demand-category models $P$ and $Q$: does a model miss rare high-demand days, or place probability on the wrong regions? Entropy summarizes uncertainty; KL measures directed distributional mismatch through expected excess log-loss when one distribution is used while another generates the data.

== Tier 1: compare uncertainty and mismatch

*Entropy* quantifies how spread out or concentrated a distribution is. A uniform distribution over many outcomes has high entropy (maximum unpredictability): "demand could be anything from 50 to 150 with equal likelihood." A concentrated distribution has low entropy (high predictability): "demand is almost always between 70 and 80." Entropy gives the ideal lower bound on how many optimally chosen yes/no questions you would need, on average, to pin down the outcome.

*KL divergence* measures the expected excess log-loss from using $Q$ when data follow $P$. KL divergence $D_("KL") (P || Q)$ quantifies this mismatch from $P$'s perspective. An operational loss function can separately evaluate the cost of staffing decisions based on the forecast. In general, $D_("KL") (P || Q) != D_("KL") (Q || P)$ because the two directions use different reference distributions.

Entropy describes uncertainty, while cross-entropy and KL compare a predictive distribution with a reference distribution. An operational loss is still needed to choose an action.

== Tier 2: definitions, properties, and binary example

#definition[
  For a discrete distribution $p$, Shannon entropy (named after Claude Shannon, who founded information theory) is
  $ H(p)=-sum_x p(x) log p(x). $
  With base-2 logarithms, entropy is measured in bits. It is the ideal lower bound on the average number of optimally chosen yes/no questions needed to identify the outcome.#footnote[For an optimal one-outcome binary prefix code with expected length $L$, $H(X) <= L < H(X)+1$; equality is not always attainable. With long block codes, the average number of bits per outcome can approach $H(X)$.]
]

*Why entropy measures both uncertainty and information.* A uniform distribution over many outcomes has high entropy because observing the outcome resolves substantial uncertainty. A distribution concentrated on one outcome has low entropy because the observation is usually predictable.

#example[
  *Demand category entropy.* Suppose demand category $D_c in {1,2,3}$ follows two possible distributions:
  - Uniform: $p_1 (1)=p_1 (2)=p_1 (3)=1/3$, so $H(p_1)=-3 times (1/3) log_2 (1/3)=log_2 (3) approx 1.58$ bits.
  - Concentrated: $p_2 (1)=0.1$, $p_2 (2)=0.8$, $p_2 (3)=0.1$, so $H(p_2) approx 0.92$ bits.

  The uniform distribution has higher entropy: demand is less predictable, but observing the outcome gives more information. The concentrated distribution has lower entropy: demand is more predictable (usually category 2), so observing the outcome gives less information.
]

#definition[
  The KL divergence $D_("KL") (P || Q)$ measures the expected excess log-loss when data follow $P$ but we use model $Q$:
  $ D_("KL") (P || Q)=sum_x P(x) log(P(x)/Q(x)) $
  in the discrete case, and
  $ D_("KL") (P || Q)=integral p(x) log(p(x)/q(x)) dif x $
  in the continuous case, when $P$ is absolutely continuous with respect to $Q$ (technical condition: roughly, $P$ doesn't put probability where $Q$ assigns zero).
]

The decomposition $D_("KL") (P||Q)=H(P,Q)-H(P)$ separates KL divergence into two pieces. Here $H(P,Q)= - sum_x P(x) log Q(x)$ is the *cross-entropy*: the expected log-loss when outcomes follow $P$ but predictions use $Q$, with an equivalent ideal code-length interpretation. The term $H(P)$ is the corresponding baseline when predictions use the true distribution $P$. Thus KL divergence is the expected excess log-loss from using model $Q$ when the true distribution is $P$.

In the lunch model, if the true demand distribution is $P$ but the team forecasts with $Q$, KL divergence diagnoses the average predictive mismatch. The team can then combine the forecast with an operational loss function that assigns costs to under- and overstaffing. This connects distributional mismatch to the staffing consequences that matter for the decision.

KL divergence has four key properties that distinguish it from ordinary distances:
- *Non-negativity:* $D_("KL") (P||Q)>=0$, with equality only when $P=Q$ almost everywhere. Under data generated by $P$, predictions based on $Q$ cannot have lower expected log-loss than predictions based on $P$.
- *Asymmetry:* $D_("KL") (P||Q) != D_("KL") (Q||P)$ in general. The expected excess log-loss from using $Q$ when truth is $P$ differs from that of using $P$ when truth is $Q$. Direction matters.
- *Not a distance:* KL does not obey the triangle inequality $d(a,c) <= d(a,b) + d(b,c)$ that distances satisfy. It is a directed divergence, not a metric.
- *Infinite penalty:* In the discrete case, if $P(x)>0$ but $Q(x)=0$ for some outcome $x$, then $D_("KL") (P||Q)=infinity$. In the continuous or general case, the divergence is infinite if $P$ assigns positive probability to a region that $Q$ assigns zero probability.

#example[
  *Binary KL with natural logs.* Let $P(0)=0.9$, $P(1)=0.1$, $Q(0)=0.5$, $Q(1)=0.5$.
  $ D_("KL") (P||Q)=0.9 ln(0.9/0.5)+0.1 ln(0.1/0.5) approx 0.368. $
  $ D_("KL") (Q||P)=0.5 ln(0.5/0.9)+0.5 ln(0.5/0.1) approx 0.511. $
  Using base-2 logs gives bits; using natural logs gives nats (natural units, using $e$ as the logarithm base).
]

The cross-entropy decomposition can compare predictive models, while a separate expected-loss calculation evaluates a staffing action.

== Tier 3: using KL to compare predictive models

Let the reference distribution of low, medium, and high demand be
$ P=(0.50,0.30,0.20). $
Compare candidate forecasts
$ Q_A=(0.45,0.35,0.20), quad Q_B=(0.60,0.25,0.15). $

Using natural logarithms, Tier 2's formulas give
#table(
  columns: (auto, auto, auto),
  table.header([*Forecast*], [*Cross-entropy $H(P,Q)$*], [*KL $D_("KL") (P||Q)$*]),
  [$Q_A$], [$1.036$], [$0.006$],
  [$Q_B$], [$1.051$], [$0.021$],
)
Both columns prefer $Q_A$. Their rankings agree because $H(P,Q)=H(P)+D_("KL") (P||Q)$ and the same $H(P) approx 1.030$ is added for both candidates. Cross-entropy is expected log-loss; KL is the expected excess over predicting with $P$ itself.

Now evaluate actions with a separate operational loss. Suppose standard staffing costs $0,1,8$ units under low, medium, and high demand, while expanded staffing costs $3,1,0$. Using $Q_A$,
$ E["loss"|"standard",Q_A]=0.45(0)+0.35(1)+0.20(8)=1.95, $
$ E["loss"|"expanded",Q_A]=0.45(3)+0.35(1)+0.20(0)=1.70. $
The forecast comparison says $Q_A$ is closer to $P$ under log-loss. The action calculation says expanded staffing has lower expected operational loss under $Q_A$. These are related through the forecast but answer different questions.

#practice[Separate predictive and operational comparisons][
  Compute cross-entropy and KL for a third candidate $Q_C=(0.50,0.35,0.15)$. Then use the same staffing-loss table to choose an action under $Q_C$. Report the predictive comparison and action comparison separately.

  #marking-hooks[Valid probability vector, correct cross-entropy and KL, correct expected losses, and a clear separation of model score from decision loss.]
]

#capability-checkpoint[Entropy, KL, and decisions][Q28--Q30]

= 11. Closing synthesis and activities

Return to the opening question and the 11:30 lunch decision. A Week 1 modeling sequence is:
1. choose what possible states matter for the decision;
2. extract useful quantities from states, such as $D$, $L$, $T$, $Y$, and $C$;
3. choose a probability rule appropriate to discrete values or continuous measurements;
4. condition to focus on a reference group or compare hidden explanations;
5. transform or simulate variables to answer operational “what if” questions;
6. aggregate workload and uncertainty, including dependence;
7. compare models and check whether they assign probability to all relevant outcomes.

#key-takeaway[
  Probability modeling requires a connected sequence of choices: define outcomes, extract useful quantities, assign probabilities, condition on information, transform or simulate variables, aggregate uncertainty, and compare predictions with observations and decisions.
]

#prompt[
  #badge-project *Mini-project checkpoint.* For a campus or personal stochastic process, submit: sample space, at least two random variables, one PMF/PDF/CDF, one conditional or Bayes update, one simulation diagnostic, and one paragraph titled “What this model still gets wrong.”
]

#prompt[
  #badge-ai *AI-assisted path.* Ask an AI tool for a model of campus food demand. Then examine it: identify its sample space, random variables, independence assumptions, likelihood/evidence terms, and one place where the proposed model is too simple.
]

#prompt[
  #badge-no-ai *Non-AI path.* Build the same model from a hand-drawn tree/table. Exchange with a peer and revise one assumption after peer critique.
]

#gedankenexperiment[Noisy measurement versus true demand][
  Suppose true demand $D$ is low, medium, or high, but the app reports a noisy continuous measurement $Y$. Which is more natural: $p(D|Y)$, $f(Y|D)$, or both? What information would you need to compute each direction?
]

= Annotated reading references

#reading-entry[Deisenroth, Faisal, and Ong, _Mathematics for Machine Learning_][
  Recommended companion for probability, Gaussian models, change of variables, and machine-learning uses of KL divergence.
]

#reading-entry[Week 1 coding habit][
  Simulate first simple processes, estimate empirical PMF/CDF, compare empirical and theoretical mean/variance, and write assumptions before trusting a model.
]

#pagebreak()
= Checkpoint Question Bank and Solutions

== Section 1: Probability spaces and granularity

*Q1 Easy.* A delivery is either late or not late. Propose a sample space.

#checkpoint-solution[
  $Omega={"late","on time"}$.
]

*Q2 Medium.* Add rain/no-rain to the delivery model. State the sample space and one event.

#checkpoint-solution[
  One sample space is $Omega={("late","rain"),("on time","rain"),("late","dry"),("on time","dry") }$. The event “rain” is ${("late","rain"),("on time","rain")}$.
]

*Q3 Hard.* A team proposes outcomes `{low demand, high demand, rain}` for predicting staffing. Critique and repair it.

#checkpoint-solution[
  The outcomes mix demand states and a weather state, so they are not mutually exclusive: “high demand and rain” can both occur. A repair is a product sample space such as ${("low","rain"),("low","no rain"),("high","rain"),("high","no rain")}$, or a richer space with demand count and weather.
]

== Section 2: Random variables and induced distributions

*Q4 Easy.* On two coin tosses, define $X=$ number of heads. What is $X("HT")$?

#checkpoint-solution[
  $X("HT")=1$.
]

*Q5 Medium.* For $Omega={"HH","HT","TH","TT"}$ with equal probabilities, compute $P_X ({1,2})$ for $X=$ number of heads.

#checkpoint-solution[
  $X in {1,2}$ occurs for `HH`, `HT`, and `TH`, so $P_X ({1,2})=3/4$.
]

*Q6 Hard.* In a demand model, distinguish the outcome, event, random variable, value, and distribution for the claim “high demand happens with probability 0.3.”

#checkpoint-solution[
  Outcome: one full possible state of the system, e.g. weather, promotion, and order count. Random variable: $D(omega)$, demand count or demand category. Value: `high`. Event: ${omega: D(omega)="high"}$. Distribution: $P_D$, with $P_D ("high")=0.3$.
]

== Section 3: Discrete distributions and PMFs

*Q7 Easy.* If late-delivery indicator $I ~ "Bernoulli"(0.2)$, what are $P(I=1)$ and $P(I=0)$?

#checkpoint-solution[
  $P(I=1)=0.2$ and $P(I=0)=0.8$.
]

*Q8 Medium.* Let $X in {1,2,3}$ denote demand category and let $Y in {"dry","rain"}$ denote weather. Their joint PMF is $p(1,"dry")=0.20$, $p(2,"dry")=0.25$, $p(3,"dry")=0.15$, $p(1,"rain")=0.05$, $p(2,"rain")=0.15$, $p(3,"rain")=0.20$. Compute $P(X=2)$ and $P(Y="rain"|X=2)$.

#checkpoint-solution[
  $P(X=2)=0.25+0.15=0.40$. $P(Y="rain"|X=2)=0.15/0.40=0.375$.
]

*Q9 Hard.* A promotion day creates social contagion: one late order makes later orders more likely to be late. Should the number of late orders in 20 orders be binomial?

#checkpoint-solution[
  Not exactly. Binomial requires independent trials with common success probability. Contagion creates dependence, and the probability of lateness changes after previous late orders. A binomial model could be used as a rough approximation only if this dependence is negligible or explicitly ignored.
]

== Section 4: Conditioning and Bayes

*Q10 Easy.* If $P(A inter B)=0.12$ and $P(B)=0.30$, compute $P(A|B)$.

#checkpoint-solution[
  $P(A|B)=0.12/0.30=0.40$.
]

*Q11 Medium.* Promotion prior is $P(K=1)=0.3$. Demand measurement likelihoods are $f(y|K=1)=0.08$ and $f(y|K=0)=0.02$ at the observed $y$. Compute $P(K=1|Y=y)$.

#checkpoint-solution[
  Evidence is $0.3*0.08+0.7*0.02=0.038$. Posterior is $0.024/0.038 approx 0.632$.
]

*Q12 Hard.* Explain why the evidence denominator in Bayes' rule must include every modeled explanation, not just the preferred one.

#checkpoint-solution[
  The denominator sums or integrates over all modeled explanations for the observation. If an important alternative explanation is omitted, the posterior can be overconfident. Thus the denominator forces comparison among causes and exposes whether the model's hypothesis space is adequate.
]

== Section 5: Continuous distributions, PDFs, and CDFs

*Q13 Easy.* If $X$ is uniform on $[0,0.1]$, what is its density height?

#checkpoint-solution[
  The density is 10 on $[0,0.1]$, because $10 * 0.1 = 1$.
]

*Q14 Medium.* If $f_X (x)=2x$ for $0<=x<=1$, compute $P(0.5 <= X <= 1)$.

#checkpoint-solution[
  $integral_0.5^1 2x dif x = [x^2]_0.5^1=1-0.25=0.75$.
]

*Q15 Hard.* A joint density is constant on the unit square. Compute $P(X+Y<=1)$ and explain geometrically.

#checkpoint-solution[
  The density is 1 on area 1. The event $X+Y<=1$ is the lower-left triangle of the unit square with area $1/2$, so the probability is $1/2$.
]

== Section 6: Expectation, variance, and indicators

*Q16 Easy.* Let $A$ be the event that a delivery is late, with $P(A)=0.2$. What values can the indicator #indicator([A]) take, and what is its expectation?

#checkpoint-solution[
  The indicator #indicator([A]) equals 1 when $A$ occurs and 0 otherwise. Therefore $E[#indicator([A])]=P(A)=0.2$.
]

*Q17 Medium.* Suppose $E[X]=3$, $E[Y]=4$, $"Var"(X)=2$, $"Var"(Y)=5$, and $"Cov"(X,Y)=1$. Compute $E[2X-Y+5]$ and $"Var"(X+Y)$.

#checkpoint-solution[
  By linearity, $E[2X-Y+5]=2 dot 3-4+5=7$. Using the covariance term, $"Var"(X+Y)=2+5+2 dot 1=9$.
]

*Q18 Hard.* Let weather $W$ satisfy $P(W="rain")=0.3$. Suppose $E[T | W="rain"]=12$ minutes and $E[T | W="dry"]=6$ minutes. Compute $E[T]$ and explain whether this calculation requires $T$ and $W$ to be independent.

#checkpoint-solution[
  By the law of total expectation, $E[T]=12 dot 0.3+6 dot 0.7=7.8$ minutes. Independence is not required: the conditional means explicitly allow the distribution of $T$ to differ between rainy and dry days.
]

== Section 7: Gaussian toolkit

*Q19 Easy.* If $X ~ cal(N)(10,4)$, what is the distribution of $(X-10)/2$?

#checkpoint-solution[
  It is $cal(N)(0,1)$.
]

*Q20 Medium.* If $X ~ cal(N)(5,9)$ and $Y=2X+1$, find the mean and variance of $Y$.

#checkpoint-solution[
  $E[Y]=2*5+1=11$. $"Var"(Y)=2^2*9=36$. Thus $Y ~ cal(N)(11,36)$.
]

*Q21 Hard.* When would a mixture of two Gaussians be more defensible than a single Gaussian for campus demand?

#checkpoint-solution[
  When observations plausibly come from two regimes, such as ordinary days and promotion days, or dry days and rainy days. A single Gaussian may place its mean between regimes and misrepresent both; a mixture represents within-regime spread and between-regime differences.
]

== Section 8: Transformations and simulation

*Q22 Easy.* If $U ~ "Uniform"(0,1)$ and $X=-ln(1-U)/2$, what distribution does $X$ have?

#checkpoint-solution[
  Exponential with rate $lambda=2$.
]

*Q23 Medium.* If $f_X (x)=3x^2$ on $[0,1]$ and $Y=X^2$, compute $F_Y (y)$ for $0<=y<=1$.

#checkpoint-solution[
  $F_Y (y)=P(X^2<=y)=P(X<=sqrt(y))=integral_0^(sqrt(y)) 3t^2 dif t = y^(3/2)$.
]

*Q24 Hard.* Why can the one-to-one change-of-variable formula fail for $Y=X^2$ when $X$ has support $[-1,1]$?

#checkpoint-solution[
  The map $x -> x^2$ is not one-to-one on $[-1,1]$: both $sqrt(y)$ and $-sqrt(y)$ map to $y$. The density must sum contributions from both branches, each with its derivative correction.
]

== Section 9: Sums and summary statistics

*Q25 Easy.* If $E[X]=3$ and $E[Y]=4$, what is $E[2X-Y+5]$?

#checkpoint-solution[
  $2*3-4+5=7$.
]

*Q26 Medium.* If independent $X,Y$ have variances 2 and 5, compute $"Var"(3X+Y)$.

#checkpoint-solution[
  $"Var"(3X+Y)=9 "Var"(X)+"Var"(Y)=9*2+5=23$.
]

*Q27 Hard.* Rainy days increase both demand and delivery delay. Explain why adding variances may understate uncertainty in total workload.

#checkpoint-solution[
  Demand and delay are positively dependent through rain, so covariance is positive. For a sum, variance includes $2"Cov"(X,Y)$. Ignoring this term treats variables as uncorrelated and can underestimate spread.
]

== Section 10: Entropy, KL, and decisions

*Q28 Easy.* Which has larger entropy: a fair coin or a coin with $P(H)=0.99$?

#checkpoint-solution[
  The fair coin has larger entropy because outcomes are more uncertain.
]

*Q29 Medium.* Let $P=(0.8,0.2)$ and $Q=(0.5,0.5)$. Write the expression for $D_("KL") (P||Q)$.

#checkpoint-solution[
  $D_("KL") (P||Q)=0.8 log(0.8/0.5)+0.2 log(0.2/0.5)$.
]

*Q30 Hard.* Suppose model $Q$ assigns zero probability to a rare but possible failure that model $P$ assigns positive probability. What happens to $D_("KL") (P||Q)$, and what modeling warning does this give?

#checkpoint-solution[
  $D_("KL") (P||Q)=infinity$ because the term with $P(x)>0$ and $Q(x)=0$ has infinite log ratio. A model that assigns zero probability to a possible outcome can therefore have infinite KL divergence even if it fits common cases.
]

#pagebreak()
= Appendices: derivation bank

== Appendix A. Gaussian conditional formula

For a joint Gaussian vector with invertible $Sigma_Y$,
$ mat(X;Y) ~ cal(N)(mat(mu_X;mu_Y), mat(Sigma_X, Sigma_(X Y); Sigma_(Y X), Sigma_Y)), $
conditioning on $Y=y$ gives
$ X|Y=y ~ cal(N)(mu_X + Sigma_(X Y) Sigma_Y^(-1) (y-mu_Y), Sigma_X - Sigma_(X Y) Sigma_Y^(-1) Sigma_(Y X)). $
This formula is the algebra behind Gaussian regression and Kalman-style updates.

== Appendix B. Product of Gaussian densities

For scalar variances $nu_0,nu_1$,
$ exp(-(x-mu_0)^2/(2nu_0)) exp(-(x-mu_1)^2/(2nu_1)) $
$ = exp(-1/2 [(1/nu_0+1/nu_1)x^2 - 2(mu_0/nu_0+mu_1/nu_1)x + c]). $
Completing the square gives variance
$ nu=(1/nu_0+1/nu_1)^(-1)=nu_0 nu_1/(nu_0+nu_1) $
and mean
$ nu (mu_0/nu_0+mu_1/nu_1) = (nu_1 mu_0 + nu_0 mu_1)/(nu_0+nu_1). $
The missing multiplicative constant is a normalization factor.

== Appendix C. Mixture mean and variance

Let $B ~ "Bernoulli"(alpha)$ and draw $Z|B=1 ~ cal(N)(mu_1,sigma_1^2)$, $Z|B=0 ~ cal(N)(mu_2,sigma_2^2)$. Then
$ E[Z]=E[E[Z|B]]=alpha mu_1+(1-alpha)mu_2. $
Also
$ E[Z^2]=alpha(sigma_1^2+mu_1^2)+(1-alpha)(sigma_2^2+mu_2^2), $
so $"Var"(Z)=E[Z^2]-E[Z]^2$, yielding the formula in the main text. The second part is between-component variance.

== Appendix D. Multivariate change of variables

If $Y=U(X)$ is differentiable and invertible from $RR^d$ to $RR^d$, then
$ f_Y (y)=f_(X) (U^(-1) (y)) abs(det(J_(U^(-1)) (y))). $
For $Y=A X+b$ with invertible $A$, this becomes
$ f_Y (y)=f_(X) (A^(-1) (y-b)) abs(det(A^(-1))). $
For standard Gaussian $X$, the exponent becomes a quadratic form in $y$, producing the multivariate Gaussian affine-transform rule.

== Appendix E. Entropy and KL derivation scaffold

Shannon's entropy is justified by three desiderata: continuity in probabilities, monotonic increase with the number of equally likely outcomes, and a grouping rule saying uncertainty from a two-stage choice should be the weighted sum of stage uncertainties. These conditions lead, up to a positive constant, to
$ H(p_1,...,p_n)=-sum_i p_i log p_i. $

For KL,
$ D_("KL") (P||Q)=sum_x P(x) log(P(x)/Q(x)) $
$ = -sum_x P(x) log Q(x) - (-sum_x P(x) log P(x)) = H(P,Q)-H(P). $
Thus KL is excess cross-entropy relative to the entropy of the true source.
