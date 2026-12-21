#import "../../templates/preprint.typ": preprint

#show: preprint.with(
  title: "An Autobiographical Post-Mortem of a Continuous LLM Companion",
  authors: (
    (
      name: "Szczepan Szpilczyński",
      affiliation: "Independent Researcher",
      orcid: "0009-0006-9595-2996",
      url: "https://github.com/Firstbober/papers",
    ),
  ),
  date: "2026-12-21",
  doi: "10.5281/zenodo.25500049",
  repo-url: "https://github.com/Firstbober/papers",
  license: "CC BY 4.0",
  abstract: [
    We report an 11-week autobiographical post-mortem (August 18 to November 5, 2026) of _Aikolite_, a continuous personal AI companion (42,941 logged events, anchored by a contemporaneous 605-turn development log across 51 active days). Rather than a stateless prompt wrapper, Aikolite combined multi-tiered long-term memory, a causal event log, a motivated persona with simulated energy and stress states, sleep-wake rhythm tracking, a virtual home with a cooking hobby, periodic autonomous initiative, and typing-paced messaging. Despite reliable everyday operation, the system did not meet its primary design objective: across 11 weeks of continuous use, we evaluated the interaction as failing to sustain perceived human-likeness along two principal dimensions: _conversational naturalness and voice distinctiveness_, and _the emergence of a believable independent life between exchanges_. We document why persistent state and elaborate simulation did not close this experiential gap, synthesize 37 deterministic safeguards (HB-1--HB-37) into five recurring LLM failure patterns, and interpret these breakdowns through established frameworks from mind perception, motivational psychology, autobiographical memory, pragmatics, and relationship science. Finally, we show how a learned decision gate collapsing to a 96.8% majority baseline, operationally invalid automated evaluations (17/85 score-null rows), and optimistic test stubs can mislead builders into mistaking healthy metrics for human-likeness.
  ],
)

#include "sections/01-introduction.typ"
#include "sections/02-related-work.typ"
#include "sections/03-architecture.typ"
#include "sections/04-experiential-failure.typ"
#include "sections/05-backstops.typ"
#include "sections/06-evaluation-traps.typ"
#include "sections/07-discussion-limitations.typ"
#include "sections/08-conclusion.typ"

#bibliography("refs.bib", title: "References", style: "ieee")

#pagebreak()
#set heading(numbering: "A.1")
#counter(heading).update(0)

#include "appendix/a-models-and-cohorts.typ"
#include "appendix/b-backstops-register.typ"
#include "appendix/c-hlb-rubric.typ"
