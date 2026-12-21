#import "../../../templates/preprint.typ": booktabs

= Evaluation Pathologies and Testing Traps

A central lesson of Aikolite is that automated evaluation can look rigorous while measuring the wrong thing. Across two months of testing, four distinct evaluation traps repeatedly threatened to overstate system quality, echoing broader critiques of LLM-as-a-judge alignment @zheng2023judging @shankar2024validators and agent benchmarking @kapoor2024agents.

== Learned Decision-Gating Collapse

To decide cheaply when the companion should act autonomously, we evaluated a small pretrained decision classifier (`convaiinnovations/laya`) on a 399-item decision ledger spanning three everyday judgments (116 reply-or-stay-silent choices, 277 contact-goal staleness checks, and 6 commitment audits). The dataset was severely imbalanced: *96.2% majority class* (384/399; for example, 115 reply vs. 1 stay-silent, and 266 unfulfilled vs. 11 fulfilled contact goals). As shown in Table 4, the off-the-shelf classifier scored 0.574 (229/399), and probability calibration on the validation split ($n=158$) left accuracy unchanged at 0.525 while worsening Expected Calibration Error (ECE 0.058 $arrow.r$ 0.067). Fine-tuning on the 241-item training split reached 0.968 (153/158) on held-out validation, *matching the 153/158 majority-class dummy baseline exactly*, with 0/4 accuracy on fulfilled contact goals and 1.0 confidence on wrong minority answers. We shelved the classifier decisively.

#figure(
  booktabs(
    columns: (2.1fr, 0.9fr, 0.8fr, 2.0fr),
    align: (left, right, right, left),
    text-size: 8.5pt,
    header: ([Model / Baseline], [Split ($n$)], [Accuracy], [Calibration / Minority Behavior]),
    [Majority-class baseline], [Full (399)], [0.962], [Always predicts majority label],
    [Stock classifier], [Full (399)], [0.574], [77/116 reply, 148/277 staleness, 4/6 commit],
    [Stock classifier (calibrated)], [Val (158)], [0.525], [ECE regressed 0.058 $arrow.r$ 0.067],
    [Majority-class baseline], [Val (158)], [0.968], [153/158 majority-class dummy],
    [Fine-tuned classifier], [Val (158)], [0.968], [0/4 fulfilled goals; 1.0 confidence on errors],
  ),
  caption: [Learned decision-gate evaluation: fine-tuning matched the majority-class dummy baseline while failing minority cases with saturated confidence.],
) <tab-laya>

== Automated Judge Operational Invalidity

Across 30 retained automated evaluation runs (85 scenario rows, 99 attempts using `deepseek/deepseek-v4-flash-0731` as the pinned judge model), *58 passed*, *10 were behavioral failures*, and *17 (20.0%) were operationally invalid* (score-null), detailed in Table 5. Four pathologies stood out: (1) early 800-token output limits were consumed by hidden reasoning steps, truncating visible evaluation verdicts; (2) strict parsers rejected over-quoted evidence snippets rather than turning formatting errors into numeric scores; (3) two behavioral-fail rows received a 1.000 judge score despite failing deterministic internal checks, while a morning-wake probe scored 0.000 after inventing an unmentioned physical object (a phone charger); and (4) summary headers reported the default primary model even when chat turns were routed to a different model. The final October 25 ten-scenario combined check passed 10/10 (conversation continuation required 1 retry; 52 model calls, under \$0.06 USD) while still coexisting with an open autonomous-reminder defect.

#figure(
  booktabs(
    columns: (2.4fr, 0.6fr, 0.8fr, 0.6fr, 0.9fr, 0.9fr),
    align: (left, right, right, right, right, right),
    text-size: 8.5pt,
    header: ([Evaluation Scenario], [Rows], [Attempts], [Pass], [Behav. Fail], [Op. Invalid]),
    [Conversation continuation], [15], [18], [6], [2], [7],
    [Morning wake & backlog handling], [11], [15], [5], [2], [4],
    [Emotional carryover], [9], [11], [5], [2], [2],
    [Pre-filled user directives], [8], [8], [8], [0], [0],
    [Direct user queries], [8], [8], [8], [0], [0],
    [Multi-message reply splitting], [8], [8], [6], [1], [1],
    [Long-term memory recall], [7], [7], [6], [0], [1],
    [Overnight message queuing], [7], [8], [5], [1], [1],
    [Consistent persona voice], [4], [7], [3], [1], [0],
    [Natural message bursts], [4], [4], [4], [0], [0],
    [Urgent interruption during sleep], [4], [5], [2], [1], [1],
    [*Total*], [*85*], [*99*], [*58*], [*10*], [*17*],
  ),
  caption: [Retained automated-judge scenario population across 30 runs. Operational invalidity (20.0% of rows) is kept strictly separate from behavioral failure.],
) <tab-judge>

== Format Brittleness, Human Preference, and Counting Errors

Narrow automated checks repeatedly diverged from lived quality. On mechanical tasks, models struggled to honor strict contracts: 146 of 162 extraction calls passed (12 failed assertions, 4 malformed outputs), all 5 failures across 28 tone checks exceeded sentence-count limits, and only 29 of 64 structured-format outputs matched the requested template (11 broke the contract). Conversely, strong retrieval did not translate into natural conversation: on a frozen 64-document / 96-query bilingual (English/Polish) set, `google/gemini-embedding-2` achieved Recall\@1 = 1.0 (median 148.7 ms global / 156.0 ms EU), fixing an earlier Polish distractor miss, yet memory recall still felt stiff in dialogue. Side-by-side comparisons proved equally noisy: twelve chat A/B rounds (219 turns: 85 A, 76 B, 58 ties) mixed models and reruns, yielding an 11--3 split (with 6 ties) even when comparing the same model against itself. Direct human preference ballots were sobering: a 4-scene persona comparison yielded 2 candidate wins, 1 baseline, and 1 neither, and a 6-scene self-sharing ballot yielded 3 preferred picks (2 without actual self-disclosure), falling below the predeclared 4/6 threshold.

Accounting errors also risked inflating metrics. An October 3 safeguard audit decomposed a misreported 163 chat-stage calls over 10 active days into 75 internal work notes and only 88 calls eligible to reach the user, preventing internal traffic from artificially boosting user-facing rates.

== Optimistic Test Stubs, Clocks, and Independent Auditing

Automated tests repeatedly gave false confidence when stand-ins erased real-world hazards: simplified storage stand-ins that skipped saving the search index hid a restart bug that lost stored memories; optimistic messaging stand-ins skipped confirmed delivery callbacks while hundreds of tests checked only queued-to-send status; simulated clocks did not speed up remote model providers; assigning near-current timestamps to archived overnight history broke continuation freshness; and an inherited status signal from an older process hid a newly started instance that was still clearing queued work. These failures prompted a shift away from test-first unit suites toward *post-hoc, black-box, independent auditing*, where a separate reviewer derives expected behavior from user-facing requirements before inspecting how the system was built.
