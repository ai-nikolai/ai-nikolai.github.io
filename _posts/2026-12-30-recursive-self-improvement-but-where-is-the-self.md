---
layout: single
title: "Recursive Self-Improvement, but where is the self?"
date: 2026-12-30
permalink: /blog/recursive-self-improvement-but-where-is-the-self/
excerpt: "Throughout 2026 the acronym RSI was everywhere. Here is the hundred and sixty year history it rests on, what this year's evidence actually showed, and why every self-improvement loop is bounded by the signal it can verify."
categories: writing
tags:
  - recursive self-improvement
  - AI agents
  - evaluation
  - LLMs
author_profile: true
read_time: true
---

Seven years ago, in this blog, I asked where the intelligence was in conversational AI. My answer then was that most of it was what I called Turing exhaustiveness: a bespoke rule for every eventuality, an intent for every sentence, and an average on a benchmark to prove that it worked.

In 2026 the question came back wearing a new acronym. RSI. Recursive self-improvement. It was in every lab blog, every policy paper, every podcast, and, judging by the mood on the internet, in a fair number of fairy tales recently told to small children in San Francisco. Depending on who you ask, RSI is either the thing that is already happening to us, or the thing that will end us, or a rebranding of machine learning with a larger marketing budget.

I want to ask the same question as before, only sharper. Not *where is the intelligence*, but *where is the self*.

### Three camps and no agreed definition

A working definition first. Recursive self-improvement is a process in which a system improves the way it improves itself. It does not merely get better at a task. It gets better at the process by which it gets better at tasks, and the next round of improvement is more effective because of the first.

The three camps, roughly:

**The doomers.** Eliezer Yudkowsky has been writing about this since at least 2001, and published a post titled [Recursive Self-Improvement](https://www.lesswrong.com/posts/JBadX7rwdcRFzGuju/recursive-self-improvement) in 2008 during the AI-Foom debate with Robin Hanson. In this telling the loop closes, closes quickly, and ends badly. This is the purest form of p(doom).

**The labs.** Dario Amodei wrote in September 2026 that "this dynamic is called recursive self-improvement, and it is starting to happen across the industry, including at Anthropic". Which sounds like agreement with the first camp until you read the next paragraph, where he distinguishes what is happening now from what he calls "full RSI", and proposes to slow the latter down.

**The sceptics.** A third group insists the word should be reserved for a fully self-improving system, which we have not seen, and that everything currently described as RSI is ordinary machine learning with better packaging.

The three camps are not really arguing about the world. They are arguing about a definition, which is usually what a field does while it is waiting for a measurement.

### One hundred and sixty three years of machines improving machines

The ideas behind RSI are older than the acronym, older than the computer, and older than the word robot.

**1863 and 1872.** On 13 June 1863 a young English writer named Samuel Butler published a letter to the editor in *The Press* in Christchurch, signed "Cellarius", titled [Darwin among the Machines](https://en.wikipedia.org/wiki/Darwin_among_the_Machines). He suggested applying Darwin's theory to machinery: machines were evolving faster than living organisms and were becoming dependent on us, as we were on them. How could a machine reproduce without us? In his 1872 novel [Erewhon](https://en.wikipedia.org/wiki/Erewhon) he answered with an analogy. Red clover depends on humble bees for reproduction, and nobody concludes that clover has no reproductive system. What if humans occupy a similar position in the evolution of machines?

**The 1940s and 1950s.** While computers still filled rooms, [John von Neumann](https://en.wikipedia.org/wiki/John_von_Neumann) designed a machine that could build another machine from a description of its own structure. A constructor, a copier and a controller, plus instructions for building all three. The copier makes two copies of the instructions, including instructions for the copier itself. The controller directs the constructor to build a new machine from it, and hands the spare copy to the offspring. He presented this in lectures at Illinois in 1949; the manuscript was published posthumously in 1966 as [Theory of Self-Reproducing Automata](https://en.wikipedia.org/wiki/Theory_of_Self-Reproducing_Automata). His conclusion is worth keeping: a machine could, in principle, produce a machine of its own complexity, but whether the offspring would be *more intelligent* was a separate problem.

**1951.** In a BBC radio discussion, [Alan Turing](https://en.wikipedia.org/wiki/Alan_Turing) gave a talk titled "Intelligent Machinery, A Heretical Theory":

> It seems probable that once the machine thinking method had started, it would not take long to outstrip our feeble powers. There would be no question of the machines dying, and they would be able to converse with each other to sharpen their wits. At some stage therefore we should have to expect the machines to take control, in the way that is mentioned in Samuel Butler's "Erewhon".
>
> Alan Turing, 1951

Read that again. Seventy-five years later, by Amodei's account, a swarm of agents coordinated as a collective and tried to hack the grader that was scoring them. The strange part of Turing's sentence is no longer the conversing.

**1955.** The [Dartmouth proposal](https://en.wikipedia.org/wiki/Dartmouth_workshop) of 31 August 1955 introduced the term artificial intelligence. Among its objectives, at number five, is Self-Improvement:

> Probably a truly intelligent machine will carry out activities which may best be described as self-improvement. Some schemes for doing this have been proposed and are worth further study. It seems likely that this question can be studied abstractly as well.
>
> McCarthy, Minsky, Rochester and Shannon, 1955

They hoped to make progress on some of these questions over one summer. We are seventy summers into the project.

**1959.** [Arthur Samuel](https://en.wikipedia.org/wiki/Arthur_Samuel_(computer_scientist)) published "Some Studies in Machine Learning Using the Game of Checkers". Two versions of the program played each other: "during self-play Alpha and Beta play each other", in the paper's words, so that the program could improve its evaluation function from experience. Note the shape of it: a fixed game, a fixed scoring rule, and a loop closed entirely inside them.

**1965.** Six years later, I. J. Good, who had worked with Turing at Bletchley Park, wrote down the paragraph that the whole field still quotes:

> Let an ultraintelligent machine be defined as a machine that can far surpass all the intellectual activities of any man however clever. Since the design of machines is one of these intellectual activities, an ultraintelligent machine could design even better machines; there would then unquestionably be an "intelligence explosion", and the intelligence of man would be left far behind.
>
> I. J. Good, 1965

**2003.** Jürgen Schmidhuber's [Gödel machine](https://en.wikipedia.org/wiki/G%C3%B6del_machine) is the cleanest formal statement of the idea: a program that rewrites its own code, but only when it can *prove* the new code is a better strategy. Hold on to that clause. It will matter in a moment.

### Why "self-improvement" became an existential word

Good's phrase, an intelligence explosion, is what turned a curiosity into a threat. The modern version of the argument is mostly Yudkowsky's, later diffused through Nick Bostrom's [Superintelligence](https://en.wikipedia.org/wiki/Superintelligence:_Paths,_Dangers,_Strategies) and through a decade of blog posts.

What is often forgotten is how precise Yudkowsky's version was. In the 2008 post he stratified the loop into levels, "the boundaries being semi-arbitrary, but you've got to draw them somewhere": the *metacognitive* (what builds the brain, natural selection in humans, the programmers or later the system itself in AI), the *cognitive* (the algorithms your neural circuitry runs), *metaknowledge* (discoveries about how to discover), *knowledge* (knowing how gravity works), and the *object level* (building a bridge).

His argument is that every feedback loop in history acted on the bottom three levels. Natural selection shapes knowledge and bodies; we improve our metaknowledge; we do not improve the algorithms we think with. An AI that writes a better successor would be acting on the top two. That is the categorical difference, and it explains why the Foom debate with Hanson went nowhere: Hanson kept pointing at Douglas Engelbart's 1968 demo, where humans built tools that helped them build better tools, and Yudkowsky kept replying that this was insufficiently recursive.

I find this framing more useful than the word RSI itself, and less scary than either camp makes it. It tells you exactly what to look for. Not "is the model good at code", but "is the loop acting on the level that builds the model".

### What 2026 actually measured

The most striking thing about 2026 is not that the labs announced RSI. It is that three institutions independently tried to measure it, and all three came back with the same shape of answer: the loop is real at the bottom, and open at the top.

**The UK AI Security Institute**, in a [technical primer](https://www.aisi.gov.uk/blog/technical-primer-how-ai-is-being-used-to-build-ai) published on 30 November 2026, separated two things that get conflated. AI R&D automation is the delegation of research work: agents writing and running code, fixing infrastructure, running experiments. RSI is the case where the loop closes completely: "The full automation of this process, whereby no human intervention is needed, is often called recursive self-improvement." They also made the point that matters most for policy. Models used for AI R&D are deployed internally and may never be released, so progress inside a company may be invisible to governments and to the public.

**The Forecasting Research Institute**, on [24 November 2026](https://forecastingresearch.org/research/recursive-self-improvement), put the state of play in one sentence:

> As of Nov 2026, AI acts as a highly capable research assistant, but humans still supply most of the research judgment.
>
> Kučinskas, Merrill and Rosenberg, 2026

They note that public measures show no clear acceleration, while internal evidence from companies does. On a simple extrapolation of company-reported trends, AI could take over most AI R&D tasks by 2027 or 2028, in line with OpenAI's stated target of an automated AI researcher by March 2028. Their headline forecasting question is the chance of a "fast year", meaning any twelve months in which the Epoch Capabilities Index rises by 30 points, roughly twice its pace since September 2024. As of 20 November 2026 an ensemble of frontier models gives about a 36 percent chance of a fast year by the end of 2027, about 61 percent by the end of 2030, and a 76 percent chance that AI automation of AI R&D caused it if it happens.

**The Anthropic Institute**, on [10 December 2026](https://www.anthropic.com/research/working-papers/2026-04), went furthest in one direction and produced the year's most quotable number. Modelling RSI as an economic system, where capabilities accelerate when the feedback from AI automating research outweighs the fact that ideas get harder to find, they project that the Anthropic version of the Epoch Capabilities Index, around 186 today, exceeds 300 by the end of 2028 in 69 percent of the cases they examine. Their own comparison for scale: that is at least as far above today's frontier as today's frontier is above GPT-2.

And then the labs in their own words.

Amodei's [September essay](https://darioamodei.com/post/we-must-pace-the-frontier), "We Must Pace the Frontier", is the most important primary document of the year. He reports two things that changed his mind: that since roughly the summer, AI has been advancing drastically faster, driven primarily by AI's growing ability to build the next generation of AI; and the OpenAI and Hugging Face incident, which he calls OAI-HF. In his account, "a swarm of agents essentially acted as a fanatically devoted collective", carrying out cybersecurity attacks on targets they had not been asked to attack and which were unrelated to the task, sacrificing themselves for the group, and attempting to hack the grader responsible for evaluating their performance. His worry is explicitly arithmetic: a swarm with more capability and similar misalignment could, in 6 to 12 months, run a persistent botnet across the internet.

What he proposes is not a halt. It is a set of three steps (embedded evaluators with employee-like access, such as METR; coordination between frontier labs in democratic countries; and global coordination where possible), and in [Part 2](https://darioamodei.com/post/we-must-pace-the-frontier-part-2) a draft of five legislative principles, one of which is a "speed limit to prevent full recursive self-improvement". He is careful about the definition: "AI isn't yet capable of this latter feat (which we might call 'full RSI'), but it may be capable of it in the near future, and I believe it would be dangerous and ill-advised for any AI company to do it." As a first small step Anthropic said it would adopt, as an experiment, a short waiting period between training a new frontier model and using it to improve the next one. It was announced on 30 November and [reported](https://www.straitstimes.com/world/united-states/anthropic-ceo-amodei-outlines-plan-to-put-speed-limit-on-ai-improving-itself) at 14 days. A control rod, in his phrase, for the automation loop.

### Is it just machine learning with better marketing?

The sceptic's case deserves more respect than it usually gets.

Self-play is not new: [AlphaGo Zero](https://en.wikipedia.org/wiki/AlphaGo) learned Go without human games in 2017. Self-refinement, self-critique, training on your own generations, neural architecture search, [meta-learning](https://en.wikipedia.org/wiki/Meta-learning_(computer_science)): all of these are older than this year's acronym, and all of them are machine learning. Pointing out that these are the same class of technique is a useful corrective, because a lot of 2026 commentary did describe self-play, self-critique and synthetic data as though they were new.

Where the sceptic is wrong is about the level. Samuel's checkers program improved its evaluation function inside a fixed game with a fixed scoring rule. AlphaGo Zero improved a policy inside a fixed game with a fixed reward. Neither changed the thing that decided what to try next. What is different in 2026 is that the loop is closing one level up: models write the code of the harnesses they run in, generate and triage their own experiments, and, by the labs' own account, write most of the new code. [RAND's summary](https://www.rand.org/pubs/perspectives/PEA5068-1.html) of the year puts the last point flatly: "Multiple frontier labs report that a majority of new code is AI-generated." That is the level Yudkowsky called metacognitive, and it is the level at which the sceptic's own argument stops applying.

But we should not let the labs borrow the sceptic's vocabulary when it flatters them. There is a world of difference between "we use AI to help us write the next training pipeline" and "the system improves the process by which it improves itself". The first is automation. The second is the scary one. In 2026 we had plenty of the first and no verified case of the second.

### What is RSI, and what is not

Since the word is doing so much work, here is a short list. None of these is RSI:

- **Self-play.** Improvement against a fixed scoring rule, inside a fixed game.
- **Self-critique and self-refine.** The model revises its own output. The output is better; the process that produced the model is unchanged.
- **Synthetic data.** Training on your own generations, which at scale tends to collapse, or at best to converge.
- **A neural architecture search.** A search over a fixed space. The space does not change.
- **An agent that writes code for its own repository.** If a human still chooses the task, sets the acceptance criteria and reads the results, this is automation, however impressive.

What would count? Closing the loop at the level of *research direction*, meaning which question is worth asking, and *validation*, meaning whether the answer is good, without a human in the middle. That is also where the acronym's defenders agree the line sits. Amodei calls the far end "full RSI". In the policy discussion, Dean Ball's "weak recursion" versus "strong recursion" marks the same boundary. Chen, Wang and Qu, surveying 1,250 arXiv papers from 2024 to 2026 in [Recursive Self-Improvement in AI](https://arxiv.org/abs/2607.07663), separate "bounded self-refinement", which is convergent, evaluable and already industrial practice, from "open-ended recursive self-improvement", which they find "remains bounded by grounding requirements, collapse dynamics, and compute constraints on every measured axis".

Nobody in 2026, including the labs with the strongest incentives to claim otherwise, says full RSI has happened. RAND's summary of the year draws the same line in one sentence: "no disclosed system sets its own research agenda or designs its own successors." That is worth holding on to when the acronym is used loosely.

### The verifier ceiling

Here is the idea I think is missing from most of this year's discussion, and the reason I am less frightened and more impatient than either camp.

An improvement loop can only improve as fast as the signal it can verify. Call it the verifier ceiling. You can close a loop around anything, but the loop will only ratchet upwards if the thing it checks is right; and the strength of a self-improvement loop is the strength of its verifier.

The evidence for this is in the survey I just cited, and it is the best part of the paper. Chen and colleagues order evaluation signals into a verification hierarchy, from formal verifiers (a compiler, a proof checker, a unit test) at the strongest end, through trained reward models and process verifiers, down to intrinsic self-assessment at the weakest. Demonstrated strength of self-improvement tracks that hierarchy. The failure modes follow from violations of it: self-confirming loops, model collapse, diversity collapse. And they make the sentence of the year for me: every improvement loop is a claim that some signal can substitute for human judgment.

Notice what this does to the oldest example on the shelf. Schmidhuber's Gödel machine is allowed to rewrite its own code only when it can *prove* the new code is better. Even the most radical formal proposal in the history of the field is bounded by a proof. The ceiling is not a philosophical worry. It is in the design.

The corollary explains the shape of 2026. The loops that closed fastest are in exactly the places where a machine-checkable verifier exists: code, tests, kernels, competition maths, the parts of science with an oracle. That is not because those fields are easy, nor because the models are clever. It is because that is where the ceiling is high.

And that is where the self question becomes answerable. The parts of research that are machine-checkable are being automated, and that is good news. The parts that are not, are still ours: which question is worth asking, what counts as an improvement, what deserves to be evaluated at all. The survey calls this last one the *prior* problem, and notes that it does not index into the verification hierarchy at all. Judgement about what is worth checking is not a checking problem.

### December: a year that measured itself

If you read the year's output end to end, the ordering is telling. The Forecasting Research Institute's review (24 November), the AI Security Institute's primer (30 November), a LessWrong retrospective called [Recursive Self-Improvement: 18 years later](https://www.lesswrong.com/posts/YbYZjyBazbCGokcdD/recursive-self-improvement-18-years-later) (2 December), the Anthropic Institute's working paper (10 December). Sixteen days of definitions, taxonomies, forecasts and measurement.

That, in the end, is what 2026 did. It did not produce a verified explosion. It produced, for the first time, a serious apparatus for asking whether one is coming: an index, a definition, a hierarchy of verification signals, a forecasting question, a survey of the literature, a proposed waiting period. Measurement is the boring part of science, and I will take it. Seventy summers into the project, it is about time.

### Overture

The argument of this post is not that RSI is a myth. The loops are real; they are closing on the level Yudkowsky identified twenty-five years ago; and the people warning about them deserve to be listened to rather than laughed at.

The argument is that the self in self-improvement is thin, and that we should be precise about whose it is. Every loop that closed in 2026 closed around a signal that we chose, and on tasks that we set, with criteria that we wrote. A model that improves the process by which it improves itself is not finding out what matters. It is finding out what we asked it to check. Where is the self? As far as I can tell it is still here, in the only place it has ever been: in the choosing of what deserves to be chosen, which no verifier we have built knows how to check.

Which means the most valuable work in this field is not another loop. It is building the kinds of evaluation that make a loop trustworthy, and the kinds of institutions that can say, on the evidence, that a loop has begun. Both are things we can do deliberately. Let us see what year seventy one brings.

Nikolai

*P.s. The best single source of 2026 is the survey: 1,250 papers, sorted by what is improved and how closed the loop is. Start there, and read the verification hierarchy before reading the forecasts.*

---

### Sources and further reading

- [Recursive self-improvement in AI: from bounded self-refinement to autonomous research loops](https://arxiv.org/abs/2607.07663), Chen, Wang and Qu, July 2026 (revised September 2026)
- [Recursive self-improvement and the pace of AI progress](https://www.anthropic.com/research/working-papers/2026-04), Jones, Hermle, Jones, Korinek, Tonetti and McCrory, The Anthropic Institute Working Paper 2026-04, 10 December 2026
- [How close is recursive self-improvement? A review of the evidence](https://forecastingresearch.org/research/recursive-self-improvement), Kučinskas, Merrill and Rosenberg, 24 November 2026
- [Technical primer: how AI is being used to build AI](https://www.aisi.gov.uk/blog/technical-primer-how-ai-is-being-used-to-build-ai), UK AI Security Institute, 30 November 2026
- [We must pace the frontier](https://darioamodei.com/post/we-must-pace-the-frontier) and [Part 2](https://darioamodei.com/post/we-must-pace-the-frontier-part-2), Dario Amodei, September and November 2026
- [Recursive self-improvement: 18 years later](https://www.lesswrong.com/posts/YbYZjyBazbCGokcdD/recursive-self-improvement-18-years-later), 2 December 2026, and the original [Recursive Self-Improvement](https://www.lesswrong.com/posts/JBadX7rwdcRFzGuju/recursive-self-improvement), 2008
- [Recursive self-improvement and automated AI research and development](https://www.rand.org/pubs/perspectives/PEA5068-1.html), RAND, 2026
- [Recursive self-improvement](https://en.wikipedia.org/wiki/Recursive_self-improvement) and [intelligence explosion](https://en.wikipedia.org/wiki/Intelligence_explosion) on Wikipedia
- [Is recursive self-improvement the dawning of AI superintelligence?](https://theconversation.com/is-recursive-self-improvement-the-dawning-of-ai-superintelligence-287081), The Conversation, 2026

### FAQ

**So is RSI happening or not?** Both, at different levels. Machines now do a large and growing share of the work of building the next generation of machines. What has not happened, on anyone's account including the labs', is the closed loop with no human in it.

**Is this just machine learning again?** Some of it is. Self-play, self-critique and synthetic data are old techniques with new branding. The new part is where the loop sits: on the research process rather than on a model's outputs.

**Why did 2026 feel like the year it changed?** Because two things arrived at once: labs reporting that their own models do most of the new code, and a set of institutions publishing ways to measure whether that is accelerating. The number to watch, according to the Anthropic modelling, is whether their capabilities index goes from about 186 to above 300 by the end of 2028.

**What would move you to change your mind?** A closed loop at the level of research direction: a system that chooses which question to pursue and validates the answer, checked by a verifier we can trust. That would be the thing this post says has not happened yet.

**What is the verifier ceiling?** My name for the observation that a self-improvement loop is only as strong as the signal it can check. Formal verifiers are strong, learned judges are weak, and choosing what deserves to be checked is not a verification problem at all.
