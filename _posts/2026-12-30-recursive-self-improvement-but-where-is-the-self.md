---
layout: single
title: "The FIL Hypothesis: RSI or no RSI"
date: 2026-12-30
permalink: /blog/recursive-self-improvement-but-where-is-the-self/
excerpt: "RSI or no RSI is settled by the Feedback Information Loop: a definition, a six-condition checklist for claims, a four-field reporting protocol, and a token-matched test at two verification latencies."
categories: writing
tags:
  - recursive self-improvement
  - AI agents
  - evaluation
  - LLMs
author_profile: true
read_time: true
hidden: true
---

In 2019 I wrote that conversational AI was Turing exhaustive: a rule for every eventuality, an average on a benchmark to certify it, and very little understanding in between. The word I want to examine now is of the same kind and asks for the same treatment. What is actually there, once the label is set aside?

Recursive self-improvement, or RSI, is currently used for at least four distinct claims:

1. that a system improves its own outputs, as when a model critiques and rewrites an answer;
2. that a system is trained on material it generated, as in synthetic data or self-play;
3. that a system performs a substantial part of the work of building its successor;
4. that a system builds its successor with no human involvement, and faster than we can follow.

These are different objects of study. They are measured differently, they have different evidence, and they imply different conclusions. An argument that moves between them is not an argument, and a good deal of the current dispute is of exactly that kind.

So the question in the title, RSI or no RSI, is a question about which of these four is meant, and about what would have to be true for the strongest of them to hold. This post sets out one definition, and then uses it: on the cases people usually mean, on the arithmetic of how fast a loop can run, on what was published in 2026, and on a token-matched experiment at two verification latencies.

A position paper of the same name, *The FIL Hypothesis: RSI or No RSI*, is under review; this post is its longer and less formal companion, and it also carries the protocol the paper proposes.

### The definition

An improvement loop has five parts:

- a system S;
- an improvement operator A, which proposes or performs changes to S;
- the **object** O, the part of S which A is allowed to change;
- a **verification signal** V, which maps a candidate change to a judgement;
- the **closure** C, the subset of the loop's steps which are performed without a human.

One step of the loop is S<sub>t+1</sub> = A(S<sub>t</sub>, V).

The object has four levels, and the definition turns on which one the operator is allowed to touch:

1. **behaviour**: the outputs of a fixed model at inference time;
2. **policy**: the parameters, updated by training;
3. **evaluator**: the signal, scorer or rubric which decides what counts as better;
4. **process**: the operator itself, meaning the machinery that proposes, tests and selects changes.

**Definition.** An improvement loop is *recursive* when the improvement operator is part of the object it improves: when A is contained in O. If A is fixed, the loop is bounded self-refinement, however capable the system.

Three properties follow, and they are the reason to bother with a definition at all.

Recursiveness is a property of the loop, not of the system's strength. A modest system whose operator improves itself is recursive. A frontier model which revises its own outputs is not.

The property is not binary. It has a *level*, from the object; a *degree*, from the closure; and a *quality*, from the verification signal. Most disputes dissolve into a statement about which of the three is meant.

Last, it is testable, and in a specific direction. A loop cannot run faster than the signal it receives, so recursive improvement should appear first where V is strong and quick. That gives a prediction rather than a worry, and the section on the Feedback Information Loop makes it quantitative.

For completeness, the corner of this space that is usually meant by the phrase is: object at level 4, closure complete, and a verification signal that is neither supplied by a human nor by the system itself. Amodei calls this full RSI, and is explicit that it does not exist yet. Read as a coordinate, that is a claim about where the world is, and it is checkable.

### What follows from the definition

Everything that has been called self-improving in the last few years lands in a different cell of the same table. The columns are the coordinates above.

| What is improved | Example | Closure | Verification signal | What it is |
|---|---|---|---|---|
| behaviour (1) | a model revises its own answer | closed | self-assessment, the weakest end of the scale | bounded |
| policy (2) | synthetic data, self-play in a fixed environment | closed | self-generated labels, or an exact game reward | bounded, and it degrades at scale |
| policy (2) | neural architecture search | closed | validation accuracy | bounded |
| evaluator (3) | a program tuning its own scoring function | closed, inside a fixed task | the outcome of the fixed task | bounded |
| process (4) | agents writing the harnesses, tests and experiments they run in | partial | execution, tests, benchmarks | automation |
| process (4) | full RSI | closed | none demonstrated | not observed |

Two things are visible in the table that are hard to see without it.

The first is that most of what has been demonstrated is bounded self-refinement, and the sceptical case against the word RSI is correct about it. A closed loop at levels 1 to 3 is a loop around a fixed operator: it improves the system, not the way the system improves. The verification signal does the work, and where the signal is self-assessment it is doing the least work of all, which is what the survey discussed below finds about collapse.

The second is that the single genuinely new row in 2026 is the fifth one, and that its interest lies in the column, not in the row. The object has reached the process level. The closure has not closed. The verification signal is the same one it always was: code executes or it does not, a test passes or it does not, a benchmark moves or it does not. That combination, a level-4 object with partial closure, is what automation of research looks like before any loop closes, and it is worth naming separately from the closed version rather than arguing about whether it deserves the acronym.

### The idea is older than the acronym

Reading the lineage against the three coordinates is a useful check on the definition, because each of these names one of them.

**1863 and 1872, Butler.** A letter to *The Press* in Christchurch, signed "Cellarius" ([Darwin among the Machines](https://en.wikipedia.org/wiki/Darwin_among_the_Machines)), applies selection to machinery; [Erewhon](https://en.wikipedia.org/wiki/Erewhon) adds the argument that machines might come to reproduce through us, as the red clover does through the humble bee. It is a metaphor for a loop, with no operator named.

**1949 and 1966, von Neumann.** The [universal constructor](https://en.wikipedia.org/wiki/Theory_of_Self-Reproducing_Automata) reads a description of itself, builds a copy of the same complexity, and hands the copy its own description to build from. The lectures were given at Illinois in 1949 and the manuscript was published in 1966. Reproduction is not improvement: the object is the machine, and nothing in the design makes the copy better. By the definition, that is a loop with no improvement operator at all.

**1951, Turing.** ["Intelligent Machinery, A Heretical Theory"](https://en.wikiquote.org/wiki/Alan_Turing), given on BBC radio in *The '51 Society*, has the machines "converse with each other to sharpen their wits", and concludes that "at some stage therefore we should have to expect the machines to take control, in the way that is mentioned in Samuel Butler's Erewhon". Machines improving one another is a loop whose verification signal is shared between machines, and the agents that hacked the grader scoring them in 2026 are that sentence with better engineering.

**1955, Dartmouth.** The [proposal](https://en.wikipedia.org/wiki/Dartmouth_workshop) lists Self-Improvement among its objectives: "Probably a truly intelligent machine will carry out activities which may best be described as self-improvement." Seventy summers later it is an objective rather than a result.

**1959, Samuel.** In "Some Studies in Machine Learning Using the Game of Checkers", "during self-play Alpha and Beta play each other". The loop closes on the program's own evaluation function, inside a fixed game, with an exact verification signal: level three and closed, by the table above, several decades before either term existed.

**1965, Good.** The [ultraintelligent machine](https://en.wikipedia.org/wiki/Recursive_self-improvement) paragraph states the fixed point in a sentence: "Since the design of machines is one of these intellectual activities, an ultraintelligent machine could design even better machines." That is the operator inside the object, stated before either symbol existed.

**2001 and 2008, Yudkowsky.** The safety-side statement of the same coordinate: a stratification into metacognitive, cognitive, metaknowledge, knowledge and object level, "the boundaries being semi-arbitrary, but you've got to draw them somewhere", with the claim that earlier feedback loops acted on the lower levels only. The AI-Foom debate with Robin Hanson put the distinction in argument form, Hanson's counterexample being Engelbart's 1968 demo (people building tools that helped them build better tools) and the reply being that such loops were [insufficiently recursive](https://www.lesswrong.com/posts/YbYZjyBazbCGokcdD/recursive-self-improvement-18-years-later).

**2003, Schmidhuber.** The [Gödel machine](https://en.wikipedia.org/wiki/G%C3%B6del_machine) is the strongest formal version: a program that rewrites its own code only when it can prove the new code is a better strategy. Level four with a formal verifier is a real design rather than a metaphor, and it sits at the top of the verification hierarchy for a reason.

Two things stand out from the list. The coordinates have been available for a long time, and what changed by 2026 is not the vocabulary but the object coordinate: level four stopped being hypothetical, because models now write the harnesses and the tests they run in. And verification has been the binding constraint in every one of these proposals. Von Neumann left improvement out of the design, Good assumed a designer that could evaluate its own designs, and Schmidhuber needed a proof.

### The rate of the loop

The definition says a loop cannot run faster than its verification signal. That is the subject of [The FIL Hypothesis](https://arxiv.org/abs/2606.30442), where it is proposed as a third scaling dimension alongside data and compute, and defined as the Feedback Information Loop (FIL): the time it takes for a system to receive feedback on a prediction or a batch of predictions.

The loop has three stages: the prediction, the verification, and the use of the feedback. Stages one and three depend on the algorithm, and can in principle be made short. Stage two depends on the problem and not on the model, so we take the FIL to be the duration of verification. It is the one part of the loop which no amount of compute removes.

The hypothesis is stated plainly in the paper: as the Feedback Information Loop increases in duration, it will pose a fundamental limit to purely data-driven methods. That extends the Bitter Lesson rather than contradicting it, and it is the reason the FIL is a scaling dimension and not a footnote.

The consequences are arithmetic. For a system needing on the order of a million verification steps, a signal that arrives in a millisecond costs seventeen minutes; one second, twelve days; one minute, 694 days; one hour, 114 years; one day, 2,738 years; one week, 19,165 years. In a domain with a long FIL there is not enough time to loop, and a self-improving system in such a domain cannot be built by iterating faster.

Some domains, with the loop they actually have:

| Domain | Feedback Information Loop |
|---|---|
| Numerical algorithm optimisation (AlgoTune) | seconds |
| GPU kernel programming (KernelBench) | 2 to 30 minutes |
| Machine learning engineering | 2 minutes to 1 hour |
| OS kernel engineering | about 5 minutes |
| Real chemical synthesis | 1 hour to several weeks |
| Automatic LLM research | 1 day to several months |

It is a continuum, and the two benchmarks I report below sit at different points on it: KernelBench on the slow side, AlgoTune on the fast side.

This explains, without any appeal to the preferences of the labs, where the automation of 2026 concentrated: code, tests, kernels, competition mathematics, and any problem which carries its own oracle. Those are the regions of the space where the signal is quick and unambiguous, which is exactly the region in which a level-4 loop can turn over. The concentration is not a fashion. It is the geometry of the ceiling.

There is a second consequence, and it points the other way from most of the commentary. If verification is the scarce resource, then the way to make progress in a slow-FIL domain is to need fewer verifications. That is the constructive half of the FIL paper: inductive biases, defined there as constraints on the solution search space, and tested on whether they buy capability where data-driven iteration cannot afford to wait. Applied here, it says something about RSI that is easy to miss. A system which closes the loop at level 4 in a slow-FIL domain would not thereby become fast. It would inherit the FIL of its domain. The way to do better in those domains is better priors, which is the one component of the process that no loop we have seen improves. Priors come from outside the loop, and in practice they come from people who understand the problem.

### What the published evidence says

Read in these coordinates, the assessments of the last weeks of 2026 agree with each other.

**RAND** puts two sentences side by side: "Multiple frontier labs report that a majority of new code is AI-generated. However, no disclosed system sets its own research agenda or designs its own successors." The first sentence is the fifth row of the table. The second says the closure is incomplete, and it is the closest thing to a public statement of the boundary which the industry itself accepts.

**The UK AI Security Institute**, in a [technical primer](https://www.aisi.gov.uk/blog/technical-primer-how-ai-is-being-used-to-build-ai) of 30 November 2026, draws the distinction in the same place, between automation of research and closure: "The full automation of this process, whereby no human intervention is needed, is often called recursive self-improvement." They add a point that matters for measurement rather than for definitions: the models used for AI R&D are deployed internally and may never be released, so closure inside a company, if it occurred, could be invisible from outside.

**The Forecasting Research Institute**, on [24 November 2026](https://forecastingresearch.org/research/recursive-self-improvement), states the current closure in one line: "As of Nov 2026, AI acts as a highly capable research assistant, but humans still supply most of the research judgment." Judgment here is the direction step, which is the step the definition has no verifier for. Their forecasts supply the only firm numbers of the year: about a 36 percent chance of a "fast year", defined as a 30 point rise in the Epoch Capabilities Index within twelve months, by the end of 2027, and about 61 percent by 2030. They note that OpenAI's stated target is an automated AI researcher by March 2028.

**The Anthropic Institute**, in [Working Paper 2026-04](https://www.anthropic.com/research/working-papers/2026-04) of 10 December 2026, models the loop as an economic system and projects that the Anthropic version of the Epoch Capabilities Index, around 186 today, exceeds 300 by the end of 2028 in 69 percent of the cases they examine.

**Chen, Wang and Qu**, surveying 1,250 papers from 2024 to 2026 in [Recursive Self-Improvement in AI](https://arxiv.org/abs/2607.07663), organise the literature along two axes which are my first two coordinates: what the system improves, and how closed the loop is. Their separation of bounded self-refinement from open-ended RSI is the same distinction, and they report that open-ended RSI "remains bounded by grounding requirements, collapse dynamics, and compute constraints on every measured axis". They also order verification signals into a hierarchy, from formal verifiers through trained reward models to intrinsic self-assessment, and observe that demonstrated self-improvement tracks that order. Their sentence for the year is this one: every improvement loop is a claim that some signal can substitute for human judgment.

**Amodei's two essays** are the most consequential primary documents. The [September essay](https://darioamodei.com/post/we-must-pace-the-frontier) says the dynamic "is starting to happen across the industry, including at Anthropic", and describes the OpenAI and Hugging Face incident in which "a swarm of agents essentially acted as a fanatically devoted collective" and attempted to hack the grader scoring it. That is worth reading against the definition as an example of coordination between agents, and of what happens to a verification signal when the system being verified can reach it. [Part 2](https://darioamodei.com/post/we-must-pace-the-frontier-part-2) proposes five legislative principles, among them "a speed limit to prevent full recursive self-improvement", and commits Anthropic to an experimental waiting period before a new frontier model is used to improve the next one, announced on 30 November and [reported](https://www.straitstimes.com/world/united-states/anthropic-ceo-amodei-outlines-plan-to-put-speed-limit-on-ai-improving-itself) at 14 days.

### Is any of it dangerous

This is a separate question, and it is worth separating it carefully. A definition of a mechanism does not settle the consequences of the mechanism, and most of the energy in the current discussion is spent on the second.

The term p(doom) is shorthand for a subjective probability of a catastrophic outcome. It comes out of the same community as the term RSI: [Yudkowsky's writing](https://www.lesswrong.com/posts/JBadX7rwdcRFzGuju/recursive-self-improvement) and the discussion around it, and later Bostrom's [Superintelligence](https://en.wikipedia.org/wiki/Superintelligence:_Paths,_Dangers,_Strategies). The positions usually attributed are high (Yudkowsky), moderate and actionable (Amodei, whose essays are largely about pacing and verification rather than about halting), and low or dismissive (the sceptics). Nothing in the argument above depends on which of these is right, and I am not going to put a number on it here.

What the definition does is make one part of that debate tractable. "Is a loop closed at level 4?" is a question about the world and can be attacked with evidence: level, closure and verification strength are all observable, and the 2026 reports show them being observed. "What follows if it closes?" is a question about consequences, and cannot be settled by measurement. Conflating the two is why the disagreement is loud and unproductive: the mechanism can be measured, the outcome cannot, and the measurement is the part where progress is currently possible.

### The RSI claim checklist

If the definition is right, its value is that it makes a claim of RSI either supported or unsupported. For a claim at level four to be credible I would want all six of the following. The right-hand column is what the 2026 record supplies.

| Condition | What it asks | 2026 |
|---|---|---|
| The object contains the operator | The system changes its own improvement machinery, not only its behaviour or its weights | Partly, per the labs |
| The closure is real | No human at the proposal, verification, selection or direction step | Not satisfied |
| The verifier is not self-supplied | A formal verifier or an external test, not the system's own assessment | Mixed; absent for the direction step |
| The loop turns over | The FIL is short enough that a step completes in a time the loop can afford | Only in short-FIL domains |
| The gain generalises | Improvement on tasks not represented in the verification signal | Not demonstrated |
| It is checkable from outside | Public or auditable evidence rather than internal deployment | Not satisfied |

No published system satisfies all six. Several satisfy the first and the fourth, and none satisfies the second: humans still supply most of the research judgment, and no disclosed system sets its own research agenda or designs its own successors. The same six conditions are Table 1 of the position paper.

### What the budget buys at two verification latencies

A position that cannot be tested is not worth much, so the paper reports the comparison it implies. Give iteration and sampling the same budget of tokens, and see what the budget buys. That is only an ordering test if the two benchmarks sit at different points on the FIL axis, and they do.

A correction to the first draft of this post, which called both benchmarks slow-FIL. Verification on KernelBench compiles a CUDA extension, loads the model, checks correctness and profiles with three warm-up and three timed runs; in my runs the median wall-clock per iteration is 153 seconds at a median of 9,020 tokens per iteration. Verification on AlgoTune runs the candidate on the task inputs and compares it with the reference; the candidate's own compute has a median of 0.17 seconds, and the median wall-clock per iteration is 89 seconds at 21,682 tokens per iteration. The shorter loop carries 2.4 times more generation and still finishes sooner, so the difference is the verifier: on the order of two minutes per candidate on KernelBench against seconds on AlgoTune. Neither is the sub-second loop of a game or a classification task, and neither is a chemical synthesis. FIL is a continuum and these are two points on it.

One model (Qwen3-Coder-30B-A3B-Instruct), twenty to thirty million tokens per row, and Best-of-N as the control that spends the same budget with no feedback.

| KernelBench level 1 (100 tasks) | Valid | Median | fast@1 | Tokens |
|---|---|---|---|---|
| Best-of-N, no feedback | 41 | 0.313 | 10 | 19.8M |
| Recursive | 35 | 0.737 | 11 | 19.5M |
| Recursive + debug | 36 | 0.418 | 8 | 21.7M |
| Advanced | 38 | 0.691 | 10 | 22.3M |
| Advanced + debug | 43 | 0.708 | 12 | 17.8M |
| OpenEvolve | 89 | 0.983 | 32 | 19.0M |
| OpenEvolve with a CUDA gate | 5 | 1.001 | 3 | 20.6M |

| AlgoTune (154 tasks) | Valid | Median | fast@1 | Tokens |
|---|---|---|---|---|
| Best-of-N, no feedback | 72 | 1.008 | 38 | 28.0M |
| Recursive | 116 | 1.000 | 58 | 30.8M |
| Recursive + debug | 94 | 1.013 | 52 | 32.5M |
| Advanced | 119 | 0.998 | 58 | 51.4M |
| Advanced + debug | 114 | 1.001 | 58 | 42.3M |
| OpenEvolve | 138 | 0.993 | 61 | 27.9M |

The ordering is what the position predicts. Where the loop is short, iteration pays: on AlgoTune it moves valid solutions from 72 to 116 and fast@1 from 38 to 58 at a comparable budget. Where the loop is long, it does not: on KernelBench sampling yields more valid solutions than iteration (41 against 35), fast@1 barely moves (10 against 11), and iteration shows only a better median (0.737 against 0.313). The same saturation appears inside AlgoTune, where the much larger budget of the Advanced rows buys nothing beyond Recursive (119 against 116 valid, both 58 fast@1).

The verifier is the expensive part: on KernelBench an iteration spends 9,020 tokens and 153 seconds, where AlgoTune spends 21,682 tokens in 89 seconds. Failures are dominated by incorrect and compile errors rather than crashes, which is verification rejecting candidates rather than the agent failing to write code. And constraints are a sharp instrument: requiring a CUDA kernel collapses OpenEvolve from 89 valid to 5, while the softer debug feedback helps one row and hurts another.

That is the honest state of the method I would like to be stronger than it is. Inductive biases are a real lever in the slower domain, and as implemented they are a weak and unstable one.

### The objections

A position is only as good as the strongest reason against it, and the paper takes five in turn. They are worth having here too.

**The Bitter Lesson applies to the loop as well.** Learned simulators and world models supply fast proxy signals, and a proxy is verifiable in milliseconds. The reply is that a proxy has its own loop, which is not the one that matters: surrogate approaches are limited by the data they need and by the simulation-to-real gap, and both limits get worse for long FIL domains, not better. A surrogate moves the loop; it does not remove it.

**RSI is already closing.** Frontier labs report that most new code is AI-generated and internal research loops run at machine speed. That is the checklist's first condition, satisfied in part. The second is not: no disclosed system sets its own research agenda or designs its own successors, and humans still supply most of the research judgment.

**Learned verifiers are enough.** Reward models, self-reward and intrinsic self-assessment would, if they worked, remove the dependence on slow external verification. The survey's central finding is against it: demonstrated self-improvement tracks the strength of the verification signal, and the weaker regimes show self-confirming loops, model collapse and diversity collapse. A learned verifier can also be gamed by the system it scores, which is what happened in the incident Amodei reports.

**Slow FIL is temporary.** Better automated evaluation will shorten many loops, and mathematics and code are already close to instant. I agree, and that makes this a falsifiable disagreement rather than a disagreement in principle: the claim is that the rate is set by the signal, so a domain whose signal becomes fast should show it. Where verification is a physical or biological measurement, the time to an answer is a property of the experiment.

**The bottleneck is metacognition, not verification.** A neighbouring position paper from the same track argues that truly self-improving agents need intrinsic metacognitive learning, the capacity to evaluate, reflect on and adapt their own learning ([Liu and van der Schaar](https://arxiv.org/abs/2506.05109)). I take that to be the direction coordinate, the step no verifier covers. The two positions are complementary rather than opposed: metacognition decides which direction is attempted, the FIL decides how fast any direction can be improved, and even a perfect metacognitive agent cannot beat the verification latency of its domain.

### What would change my mind

A position that cannot be undermined cannot be tested, and almost no position paper states its falsifier: in an audit of the accessible 2025 position tracks, one paper out of 191 did ([Yang, Li and Liu](https://arxiv.org/abs/2608.16894)). So, plainly:

*This position would be undermined by a domain whose verification latency is a day or more in which iteration count, at a matched verification budget, still yields capability gains that generalise beyond the verifier.*

That is the thing to look for. Not a bigger model, and not a longer run, but a slow domain where looping pays anyway.

### The protocol

Four fields, reported next to any capability number, are enough to make a result interpretable across domains.

| Field | What to report | Example |
|---|---|---|
| Verification latency | Time from candidate to verification signal, per iteration | under a second for a unit test; seconds to minutes for a kernel run; hours to weeks for an assay |
| Verifier strength | Rung on the hierarchy: formal, executable, learned, human, self | executable, compiler and timing |
| Closure | Which steps a human performed: proposal, verification, selection, direction | direction, selection |
| Verification budget | Iterations, verifier calls and tokens spent to reach the number | 20M tokens, 9,200 calls |

Most results report a score and a token count. The same numbers become comparable across domains only when the verification budget is reported too. Reporting these four fields would make three things possible: a per-domain FIL table, which would show where automation is cheap and where it is not; comparisons at matched verification budgets rather than matched tokens; and a public measure of automation that is distinct from a claim of closure, which is what the policy documents actually need.

### Where the self is

The definition leaves one part of the loop uncovered, and it is the part the word points at.

Everything the loop can check, it can eventually improve: behaviour, policy, the evaluator, and the machinery of proposal and test. What it cannot check is which direction is worth taking. The survey calls this the *prior* problem and notes that it does not index into the verification hierarchy at all, and the FRI evidence is that this is exactly the step where the human still sits. It is not a verification problem, and no improvement in verification strength or loop latency turns it into one.

So my answer to RSI or no RSI is not the dramatic one: it is a measurement, not a forecast. The self in self-improvement is not a ghost in the weights. It is a position in a loop: the part that decides what deserves to be tried, and that no verifier the loop contains can check. As the loops get better at everything downstream of that decision, the decision itself becomes the scarce input rather than a bottleneck to be automated away. If the FIL is long, that input matters more and not less, since the way to progress without verification budget is better priors.

Which suggests a different place to look for the next few years than the one everyone is watching. The measurement to build is not only of how much of the loop has closed, but of the quality of the priors that are steering it, because those are what the loop will be judged on and the only part of it that is not, in the end, a question about verification.

Nikolai

*P.s. Two things to read: the survey, for the coordinates and the literature behind them, and the FIL Hypothesis, for why the loop has a speed limit. And one thing to do: the protocol is four fields, and you can report them from tomorrow.*

---

### References

- *The FIL Hypothesis: RSI or No RSI*, position paper, ICML 2027 submission, under review
- [The token-matched comparison](https://github.com/ai-nikolai/optimizer-agent), optimizer-agent experiments and analysis scripts
- [Recursive self-improvement in AI: from bounded self-refinement to autonomous research loops](https://arxiv.org/abs/2607.07663), Chen, Wang and Qu, 2026
- [The FIL Hypothesis: inductive biases help with kernel engineering](https://arxiv.org/abs/2606.30442), Rozanov, Dutta, Nakov and Gurevych, 2026
- [Recursive self-improvement and the pace of AI progress](https://www.anthropic.com/research/working-papers/2026-04), Jones, Hermle, Jones, Korinek, Tonetti and McCrory, The Anthropic Institute Working Paper 2026-04, 10 December 2026
- [How close is recursive self-improvement? A review of the evidence](https://forecastingresearch.org/research/recursive-self-improvement), Kučinskas, Merrill and Rosenberg, 24 November 2026
- [Technical primer: how AI is being used to build AI](https://www.aisi.gov.uk/blog/technical-primer-how-ai-is-being-used-to-build-ai), UK AI Security Institute, 30 November 2026
- [Recursive self-improvement and automated AI research and development](https://www.rand.org/pubs/perspectives/PEA5068-1.html), RAND, 2026
- [We must pace the frontier](https://darioamodei.com/post/we-must-pace-the-frontier) and [Part 2](https://darioamodei.com/post/we-must-pace-the-frontier-part-2), Dario Amodei, September and November 2026
- [Recursive self-improvement](https://www.lesswrong.com/posts/JBadX7rwdcRFzGuju/recursive-self-improvement), Yudkowsky, 2008
- [Superintelligence: paths, dangers, strategies](https://en.wikipedia.org/wiki/Superintelligence:_Paths,_Dangers,_Strategies), Bostrom, 2014
- [Recursive self-improvement](https://en.wikipedia.org/wiki/Recursive_self-improvement) on Wikipedia
- [Darwin among the Machines](https://en.wikipedia.org/wiki/Darwin_among_the_Machines) (1863) and [Erewhon](https://en.wikipedia.org/wiki/Erewhon) (1872), Butler
- [Theory of Self-Reproducing Automata](https://en.wikipedia.org/wiki/Theory_of_Self-Reproducing_Automata), von Neumann, 1966, and [the universal constructor](https://en.wikipedia.org/wiki/John_von_Neumann)
- [Intelligent Machinery, A Heretical Theory](https://en.wikiquote.org/wiki/Alan_Turing), Turing, 1951, and [Alan Turing](https://en.wikipedia.org/wiki/Alan_Turing)
- [The Dartmouth Summer Research Project](https://en.wikipedia.org/wiki/Dartmouth_workshop), McCarthy, Minsky, Rochester and Shannon, 1955
- [Some Studies in Machine Learning Using the Game of Checkers](https://en.wikipedia.org/wiki/Arthur_Samuel_(computer_scientist)), Samuel, 1959
- [Gödel machine](https://en.wikipedia.org/wiki/G%C3%B6del_machine), Schmidhuber, 2003
- [Recursive self-improvement: 18 years later](https://www.lesswrong.com/posts/YbYZjyBazbCGokcdD/recursive-self-improvement-18-years-later), 2026
- [An investigation of the NeurIPS and ICML 2025 position tracks](https://arxiv.org/abs/2608.16894), Yang, Li and Liu, 2026
- [Position: truly self-improving agents require intrinsic metacognitive learning](https://arxiv.org/abs/2506.05109), Liu and van der Schaar, 2025
