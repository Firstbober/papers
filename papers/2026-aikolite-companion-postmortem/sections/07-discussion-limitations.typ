#import "../../../templates/preprint.typ": booktabs

= Discussion, Design Principles, and Limitations

== Psychological and Pragmatic Synthesis

To make Aikolite's post-mortem actionable for interdisciplinary researchers, Table 6 maps six primary observed failure modes onto established constructs from cognitive psychology, relationship science, and pragmatics, yielding concrete testable hypotheses for future controlled studies.

#figure(
  booktabs(
    columns: (1.7fr, 1.5fr, 2.6fr),
    align: (left, left, left),
    text-size: 8.2pt,
    header: ([Observed Aikolite Failure], [Human-Science Construct], [Testable Hypothesis for Controlled Follow-Up]),
    [High agency infrastructure + misfiring wake/emotion cues (HB-32, HB-34)], [Mind Perception: Agency vs. Experience @gray2007dimensions @gray2012feeling], [Gating experiential claims on physical/temporal state reduces uncanny perceptions in multi-week use.],
    [97.3% / 72.6% housekeeping; 25/25 identical cooks], [Self-Determination Theory: intrinsic vs. extrinsic @deci2000what], [Separating internal maintenance from autonomous interest-selection increases perceived independent life.],
    [27/33 referent drift (HB-14); priority bleed (HB-32)], [Self-Memory System: working self @conway2000construction], [Enforcing self-vs.-user provenance in retrieval improves perceived autobiographical continuity.],
    [Oct 31 provenance claim + repeated question], [Common Ground & Repair @clark1991grounding @schegloff1977preference], [Explicit provenance tracking and repair-first turns after confusion signals improve conversational naturalness.],
    [Therapy-speak, filler, redundant check-ins (HB-9, HB-20)], [Perceived Partner Responsiveness @reis2004perceived], [Reducing unsolicited coaching and redundant bids raises validated PPR scores over multi-week trials.],
    [Emergence Paradox under 37 deterministic rails], [Mindless cues vs. effectance scrutiny @nass2000machines @epley2007seeing], [Longitudinal ($>4$ week) evaluations expose mechanicality missed by short ($<1$ hour) user studies.],
  ),
  caption: [Interdisciplinary mapping from observed Aikolite failures to human-science constructs and testable hypotheses.],
) <tab-psych-map>

Our four-phase trajectory (Section 4.1) illustrates this longitudinal shift directly: early defects were attributed to unfinished subsystems, whereas prolonged everyday use progressively exposed mechanicality and coincided with waning engagement (from 269 builder turns in September to 7 in November). Importantly, these negative findings apply to *open-ended everyday companionship*, not to bounded, clinically fine-tuned, and supervised therapeutic protocols such as Therabot @heinz2025therabot, where clear session goals and human oversight frame the interaction. Rather, Aikolite's long-horizon drift, unsolicited coaching, and fragile automated evaluation align with 2026 safety findings on social sycophancy @cheng2026sycophantic and context-length degradation in general-purpose models @moore2026delusioneval.

== Interdisciplinary Evaluation Agenda

Future multi-rater companion evaluations should not rely solely on memory recall benchmarks or automated judge scores. Instead, we recommend pairing *operational telemetry* (confirmed delivery receipts, provenance tracking, operational-invalidity rates, and opportunity-aware `D/M/C/U` rubric audits) with *validated human-perception instruments*, specifically Mind Perception (Agency/Experience) @gray2007dimensions and Perceived Partner Responsiveness @reis2004perceived, measured longitudinally across weeks rather than single sessions. As a natural follow-up to this post-mortem, the 37 safeguards (HB-1--HB-37) can be formalized into an open, deterministic cross-model stress suite, while the 87-item rubric (HLB-01--HLB-87) can anchor controlled multi-user longitudinal evaluations.

== Practical Design Principles for Builders

Distilled from our 11-week post-mortem, seven practices help builders avoid mistaking working infrastructure for a convincing companion:

*1. Separate persistence from subjective continuity.* Treating stored memory rows, event logs, or simulated mood numbers as proof of an inner life confuses storage with experience. Measure whether the companion _selectively_ recalls and _naturally_ refrains from reciting facts in conversation.

*2. Separate housekeeping from independent life.* Counting background tasks, web searches, or memory cleanup as "having a life" creates the maintenance-as-life trap. Track activity origin explicitly (housekeeping vs. user-origin vs. self-originated interest) and enforce hard scope walls (HB-35) so maintenance never leaks into chat.

*3. Keep physical delivery, queued state, and quality separate.* Checking queued-send status or server success codes conflates transport with behavior. Require confirmed delivery receipts for physical delivery, and treat transport success as orthogonal to conversational quality.

*4. Make test stand-ins model the hazard, not just the happy path.* Empty storage stubs or instant fake clocks erase restart, concurrency, and provider-latency failure modes. Use order-aware stand-ins, realistic contract checks, and explicit shutdown safeguards; separate real-world clock time from cumulative active uptime.

*5. Never launder operationally invalid automated evaluations.* Retrying until green or counting formatting, budget, or quote-bound failures as zero-score behavior corrupts evaluation. Log operational invalidity as a first-class category alongside behavioral failure, and inspect stop reasons for hidden-reasoning token starvation.

*6. Respect minority baselines before deploying learned gates.* Adopting a fine-tuned classifier because validation accuracy is 96.8% on an imbalanced ledger invites majority collapse. Always compare against the majority-class dummy baseline and inspect per-class minority recall and calibration.

*7. Keep the human experience as the non-negotiable oracle.* Passing test suites, green automated checks, or rubric counts cannot override lived experience of voice and autonomy. Use structured rubrics (`D/M/C/U`) to diagnose gaps, not to declare a companion human-like.

== Limitations and Threats to Validity

This study has four primary limitations @runeson2009guidelines @neustaedter2012autobiographical. First, the experiential evaluation reflects our 11-week idiographic ($N=1$) trajectory with a single persona configuration; while the contemporaneous 605-turn development log mitigates retrospective recall bias and idiographic longitudinal observation captures within-person dynamics missed by cross-sectional averages @molenaar2004idiographic, it does not establish population-level generalization. Second, *builder transparency* introduces an unavoidable confound: because we designed the persona, inspected logs, and debugged the 37 safeguards, we were never in the position of a naive user. Knowing when cooldowns, wake timers, and mood updates fire makes suspending disbelief harder than it might be for an uninitiated user, a core tension of autobiographical design @desjardins2018tensions; while this limits claims about naive first impressions, it sharpens observation of long-horizon mechanicality. Third, continuous everyday operation motivated cost- and latency-bounded models (`deepseek/deepseek-v4-flash-0731`, `google/gemma-4-31b-it`, `inclusionai/ling-3.0-flash`, `z-ai/glm-5.3-flash`), and prompts, routing, and safeguards evolved continuously across cohorts. Whether larger flagship or persona-fine-tuned models overcome these five failure patterns or merely shift them, as *DelusionEval* @moore2026delusioneval suggests for long-context safety, remains an open empirical question; we therefore report existence proofs of failure modes rather than isolated single-variable causal attributions. Fourth, early August founding dialogues survive as dated digests rather than complete verbatim transcripts.

== Privacy, Ethics, and Redacted Artifact Scope

Following Desjardins and Ball @desjardins2018tensions, publishing first-person companion research requires protecting domestic intimacy and third-party privacy. All aggregate metrics were extracted offline from archived production logs while withholding all raw messages, development session transcripts, private journal entries, prompts, credentials, database files, and personal identifiers. The public repository (`https://github.com/Firstbober/papers`) releases only this Typst manuscript, the verified BibTeX bibliography, model/routing provenance (Appendix A), the full 37-backstop register (Appendix B), and the full 87-item behavioral rubric (Appendix C).
