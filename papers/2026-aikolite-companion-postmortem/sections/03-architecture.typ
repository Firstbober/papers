#import "../../../templates/preprint.typ": booktabs

= System Architecture

Aikolite was deliberately _not_ a stateless prompt wrapper. Mapped onto CoALA @sumers2024coala, the system separated working memory, long-term episodic and semantic memory, internal reflection, and outward actions across six conceptual layers: core state and event history, background scheduling, persona and prompt assembly, semantic memory retrieval, messaging adapters, and runtime coordination.

*Founding Persona and Memory Decisions.* Three design choices shaped the experiment. First, rather than routing every reply through a two-pass style rewriter (which risked making every message sound uniformly manufactured), we chose a single tool-using agent per turn guided by persona instructions. Second, rather than discarding old memories by time decay, Aikolite used multi-tiered consolidation: verbatim conversation records, daily summaries, multi-day summaries, and consolidated long-term memories tagged with participants, salience, and emotional weight. Third, the companion's profile encoded reserved, nocturnal, and task-oriented personality traits, goals, and sentiments, aiming for visible behavior to emerge from *simulated mood states $times$ personality traits $times$ goals $times$ virtual environment $times$ expression* rather than scripted lines.

*Causal Event Log and Delivery Boundary.* Every meaningful change in the companion's life passed through a single append-only causal event log with a fixed set of allowed sources (conversation turn, autonomous initiative, background reflection, sleep, virtual world, delivery, and plugins) and mandatory links to the triggering event. Internal billing records, message tables, and queued outgoing items were kept strictly separate from the causal event stream so that an API call or a retry attempt could never be mistaken for a message actually arriving on the user's phone. As illustrated in Figure 1, incoming triggers update persistent state through this central log, and outward replies cross a dedicated delivery boundary that records success only after the messaging platform confirms receipt.

#figure(
  block(
    width: 100%,
    inset: (x: 4pt, y: 10pt),
    stroke: none,
  )[
    #set text(size: 8.5pt, hyphenate: false)
    #set par(justify: false, leading: 0.55em)
    #grid(
      columns: (1fr, auto, 1.1fr, auto, 1fr),
      align: center + horizon,
      gutter: 6pt,
      rect(inset: (x: 8pt, y: 9pt), radius: 3pt, fill: rgb("#edf2f8"), stroke: 0.6pt + black)[
        *Triggers*\
        #v(2pt)
        Incoming Messages\
        Sleep / Wake Rhythm\
        Autonomous Tick (15 min)
      ],
      [ $arrow.r$ ],
      rect(inset: (x: 8pt, y: 9pt), radius: 3pt, fill: rgb("#fdf4e7"), stroke: 0.6pt + black)[
        *Persistent State*\
        #v(2pt)
        Causal Event Log\
        Tiered Long-Term Memory\
        Virtual Home & Persona
      ],
      [ $arrow.r$ ],
      rect(inset: (x: 8pt, y: 9pt), radius: 3pt, fill: rgb("#eef6ef"), stroke: 0.6pt + black)[
        *Delivery Boundary*\
        #v(2pt)
        Action Dispatch\
        Safeguards & Pacing\
        Confirmed Receipt
      ],
    )
  ],
  caption: [Aikolite's conceptual architecture: triggers update persistent state through a single causal event log, and outward replies cross a delivery boundary that records completion only after the messaging platform confirms receipt.],
  kind: image,
) <fig-arch>

*Memory, Time, Sleep, and Virtual Home.* New long-term memories were processed one at a time (embedded, checked for near-duplicates, then merged or inserted) with a rebuildable search index stored alongside them. On October 4, semantic embeddings migrated from a small local model to a larger multilingual model to resolve cross-language retrieval errors (exact model and routing provenance appears in Appendix A). Emotional appraisal separated expressed intensity from held-back feeling, while five simulated homeostatic states (reward, stress, sleep pressure, cognitive energy, and emotional energy) shifted across waking hours and sleep. The clock separated _real-world clock time_ (used for overnight sleep and wake-settling deadlines) from _active runtime uptime_ (used for retry delays). Messages arriving during sleep were queued until morning or triggered a gentle wake with a 2--10 minute settling window (HB-34), and long background tasks held expiring write permissions so timed-out jobs could not alter state after shutdown. In a September 20 redesign, a deterministic virtual home added rooms, everyday actions (rest, movement, kitchen, desk), and a virtual cooking hobby producing recipe cards. Two planned components never entered live autonomous use: a small learned decision classifier was shelved after failing its trust evaluation (Section 6), and a consent-gated plugin system remained deferred.
