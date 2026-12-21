#import "../../../templates/preprint.typ": booktabs

= Experiential Failure in Production

This section presents our 11-week longitudinal evidence from the inside out: first tracing how our perceptions and working hypotheses shifted in real time across the development log (Section 4.1), then bounding the retained production windows and rubric audit (Section 4.2), and finally examining the two core experiential breakdowns: conversational voice (Section 4.3) and the maintenance-as-life trap (Section 4.4).

== Longitudinal Trajectory of Perceptions and Design Pivots

To guard against retrospective hindsight bias, we analyzed the contemporaneous development log spanning August 18 to November 5, 2026: *605 builder turns across 51 active days*. Even the monthly effort curve mirrors the arc of enthusiasm and waning use, rising from *212 turns in August* to a peak of *269 in September*, dropping to *117 in October*, and closing with *7 turns in November*. Table 1 summarizes the four phases, each anchored in shifting expectations and disconfirming signals from daily use.

#figure(
  booktabs(
    columns: (1.55fr, 0.45fr, 1.85fr, 2.15fr),
    align: (left, right, left, left),
    text-size: 8.1pt,
    header: ([Phase & Window], [Turns], [Working Hypothesis], [Key Pivot / Disconfirming Signal]),
    [1. Founding bet\ (Aug 18--30)], [212], [Simulating brain-like subsystems will yield emergent companionship.], [Dry initial exchanges attributed to missing memory and emotion stages; belief that frequent background cycles would yield natural attachment.],
    [2. Concessions & escalation\ (Aug 31--Sep 29)], [269], [Hardcoded fixes, model swaps, and a virtual home will create voice and autonomy.], [First backstops register (Aug 31); replies stay "shaped" or therapeutic; Sep 20 virtual-home & auditing redesign.],
    [3. Uncanny wall & drift\ (Sep 30--Oct 28)], [117], [Better retrieval, fewer rails, and self-disclosure will close the remaining gap.], [Decision gate shelved; tacit discomfort; 2.7 s "just woke up" break (Oct 7); waning engagement (Oct 20).],
    [4. Rubric & closure\ (Oct 30--Nov 5)], [7], [Define human-likeness explicitly and audit live behavior against it.], [87-item HLB audit exposes wide behavioral gaps (Section 4.2); quiet final week confirms maintenance loops (Section 4.4); experiment ended.],
  ),
  caption: [Four-phase longitudinal trajectory derived from the 605-turn contemporaneous development log (August 18 to November 5, 2026).],
) <tab-trajectory>

Across the 11 weeks, the log reveals a recurring *escalation cycle* rather than steady convergence. Beginning from an explicit anti-hardcoding rule (_"find any behavior that should be emergent but is hardcoded,"_ Aug 18), early flatness was first attributed to missing subsystems rather than model limits. Ungrounded fabrication on August 31 forced the first formal concession into the Hardcoded Backstops Register (Section 5), and five days later (September 5) we began recording resolved and unresolved defects systematically for later synthesis. Yet continuous hosting, model swaps (DeepSeek, GLM, Gemma), sampling changes, and the September 20 virtual-home and independent-auditing redesign still left replies feeling overly therapeutic or uniformly _"shaped."_ By October, dissatisfaction had turned tacit (_"it is hard to put into words, which is why we looked to [human texting] datasets to find what is bothering us,"_ Oct 2), uncanny timing breaks persisted (HB-34), and both building and daily conversation tapered off (_"we took so much time, yet barely interact with each other,"_ Oct 20). Only stepping back from bug-by-bug patching on October 30 to ask _"if they were human, how would their day look?"_ produced the 87-item HLB rubric, whose quiet-week follow-up led us to end the experiment on November 5.

== Retained Production Windows and Rubric Assessment

To quantify the breakdowns traced across Phases 1--4 without pooling incompatible deployment periods, we bound production evidence across three distinct windows: (1) the *lifetime production snapshot* (September 2 to November 5, 2026, covering retained production logs after early August prototyping digests through the end of the experiment); (2) the *October 30 seven-day review window* (October 23 to October 30, 2026); and (3) the *post-cutoff extension* (October 30 to November 5, 2026). Table 2 summarizes the retained production populations.

#figure(
  booktabs(
    columns: (2.6fr, 1.3fr, 1.3fr),
    align: (left, right, right),
    text-size: 8.8pt,
    header: ([Measure], [Lifetime Snapshot], [Post-Oct 30 Extension]),
    [Logged events], [42,941], [5,890],
    [Stored messages (incl. internal/historical)], [731], [7],
    [Incoming user messages], [---], [2],
    [Logical outgoing messages], [---], [5],
    [Sent message pieces], [534], [7],
    [Autonomous background work events], [1,626], [343],
    [Completed virtual hobby sessions], [93 (historical)], [0],
    [Private nightly journal entries], [---], [2],
  ),
  caption: [Retained production populations across the lifetime snapshot and the non-overlapping 6.5-day post-October 30 extension. Dashes (---) indicate fields disaggregated only during the post-October 30 audit.],
) <tab-prod>

On the frozen October 30 assessment, the 87-item Human-Like Behavior (HLB) rubric (Appendix C) yielded *24 demonstrated, 19 mixed, 2 contradicted, and 42 unobserved/insufficient* dispositions. Nearly half of the rubric (42/87, 48.3%) went unobserved in that single seven-day window because many criteria require uncommon situational triggers such as announced absences, misjudged teases, or direct questions about care. Among the 45 criteria with live opportunity, *21 (46.7%)* were mixed or contradicted. Because items overlap and opportunities vary, this remains a structured diagnostic map rather than a percentage-human score.

== Voice and Conversation

Across all four phases, from the dry initial August 21 exchange through the final October 31 interaction, conversational voice never stabilized into a convincing persona. An early 29-reply audit found that 79% of replies had four or more sentences, 8 asked multiple questions, 3 leaked numeric internal state, and 1 pair was near-duplicate. In an October 4 closed-topic evaluation (four scenarios, eight delivered replies), we rated both multi-turn exchanges as "neither," citing generic filler, awkward phrasing, and unnecessary replies. In an October 5 long-context test (six delivered replies), both test replies contained duplicated, self-correcting meta-commentary. Even when an isolated evaluation scored 0.88 from a model judge, the sampled unprompted check-in still emitted a forbidden em-dash (banned under HB-13 as a stylistic AI tell).

Two brief paraphrased episodes illustrate how these defects felt in daily use. When we answered with a minimal closing word such as _"fair,"_ the companion treated it as a prompt for unsolicited supportive check-in phrasing rather than simply letting the exchange end (HB-9). In the October 31 exchange, an autonomous message framed a technical article that we had supplied as something the companion had discovered, violating *common-ground provenance* @clark1991grounding. When challenged, it acknowledged the error, yet a later autonomous question repeated the same technical angle and failed to adapt to our minimal confusion signal, exhibiting a breakdown in *other-initiated conversational repair* @schegloff1977preference. Across these episodes, generic filler, therapy-speak, and repetitive bids actively eroded *Perceived Partner Responsiveness* @reis2004perceived, leaving us feeling managed rather than understood.

== The Maintenance-as-Life Trap

The most instructive failure for builders is that *autonomous activity volume did not produce a convincing independent life*. Historically, the system _did_ enact 93 virtual cooking sessions (last completed October 22) and saved private nightly journal entries (including two in the extension of 458 and 449 characters). Yet inspection of 25 completed cooks revealed all 25 repeated the exact same virtual recipe with low computed taste and zero variety. Worse, in late windows, internal housekeeping crowded out independent life: in October 23--30, *402 of 413 autonomous background work events* (97.3%) concentrated on a single memory-maintenance task, repeatedly turning housekeeping into reasons to ask us for material. The post-October 30 extension made this imbalance stark: across 6.5 quiet days with only *2 incoming user messages*, the system logged *343 autonomous background work events*. Precisely when minimal user prompting left maximum room for an independent life to emerge, all 343 events broke down into *249 memory-maintenance*, *63 user-origin technical discussion*, *28 weekly-reflection*, *3 contact*, and *0 new hobby sessions* (Figure 2). Similarly, 265 web search calls across 170 distinct queries demonstrated repeated searching rather than independent curiosity or fully read articles. Viewed through *Self-Determination Theory* @deci2000what, scheduled work cycles generated activity volume without perceived intrinsic volition, which we read as extrinsic housekeeping rather than an autonomous life.

#figure(
  block(width: 100%, inset: (y: 8pt))[
    #set text(size: 8.5pt, hyphenate: false)
    #set par(justify: false)
    #grid(
      columns: (1.6fr, 2.9fr, 0.8fr),
      row-gutter: 7pt,
      column-gutter: 8pt,
      align: (left + horizon, left + horizon, right + horizon),
      [Memory maintenance],
      box(width: 100%, stroke: (left: 0.6pt + luma(110)), inset: (y: 1pt))[#rect(width: 72.6%, height: 10pt, fill: rgb("#4a6fa5"), stroke: none)],
      [249 (72.6%)],
      [User-origin topic],
      box(width: 100%, stroke: (left: 0.6pt + luma(110)), inset: (y: 1pt))[#rect(width: 18.4%, height: 10pt, fill: rgb("#8faadc"), stroke: none)],
      [63 (18.4%)],
      [Weekly reflection],
      box(width: 100%, stroke: (left: 0.6pt + luma(110)), inset: (y: 1pt))[#rect(width: 8.2%, height: 10pt, fill: rgb("#b4c6e7"), stroke: none)],
      [28 (8.2%)],
      [Contact],
      box(width: 100%, stroke: (left: 0.6pt + luma(110)), inset: (y: 1pt))[#rect(width: 0.9%, height: 10pt, fill: rgb("#d9e1f2"), stroke: 0.4pt + black)],
      [3 (0.9%)],
      [New hobby sessions],
      box(width: 100%, stroke: (left: 0.6pt + luma(110)), inset: (y: 1pt))[#rect(width: 0pt, height: 10pt, fill: none, stroke: none)],
      [0 (0.0%)],
      [],
      box(width: 100%, stroke: (top: 0.5pt + luma(110)), inset: (top: 3pt))[
        #set text(size: 7.5pt, fill: luma(80))
        #grid(columns: (1fr, 1fr, 1fr), align: (left, center, right), [0%], [50%], [100%])
      ],
      [],
    )
  ],
  caption: [Distribution of all 343 autonomous background work events in the post-October 30 extension: internal maintenance and user-origin loops accounted for 91.0% of autonomous work, with zero new hobby sessions.],
  kind: image,
) <fig-work>
