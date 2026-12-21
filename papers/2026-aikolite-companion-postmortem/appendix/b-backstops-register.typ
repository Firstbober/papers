#import "../../../templates/preprint.typ": booktabs

#pagebreak()

= Complete Hardcoded Backstops Register (HB-1--HB-37)

Table B.1 lists all 37 deterministic safeguards and structural guards registered during development (32 active when the experiment ended, 5 retired or superseded, plus partial retirement of HB-23).

#v(12pt)
#text(size: 9pt)[*Table B.1:* Complete register of Aikolite's 37 hardcoded safeguards (HB-1--HB-37).]
#v(6pt)
#booktabs(
  columns: (0.6fr, 0.65fr, 2.25fr, 2.5fr),
  align: (left, left, left, left),
  text-size: 8pt,
  inset: (x: 5pt, y: 4pt),
  header: ([ID], [Status], [Mechanism / Where], [Triggering LLM Failure / Removal Condition]),
  [HB-1], [Active], [Deterministic schedule fire-time confirmation], [Model stated "18:02" for an 18:37 tool result. Permanent.],
  [HB-2], [Active], [Reject past-time one-shot reminders], [Observed in a live turn. Permanent correctness guard.],
  [HB-3], [Active], [Fixed trust-tier thresholds (.70, .20/.35)], [Deterministic boundary tests; revisit only by explicit design change.],
  [HB-4], [Active], [Style-drift debounce (threshold = 3)], [Avoids per-change LLM cost; tune on live over/under-derivation.],
  [HB-5], [Retired], [Randomized message-piece gap schedule], [Superseded 2026-09-30 by typing-paced delivery (HB-31).],
  [HB-6], [Active], [Pre-seeded style baseline in tests], [Prevents implicit LLM calls in deterministic scenarios. Permanent.],
  [HB-7], [Active], [Reply-splitting probe calibrated to 12 commands], [Message-queue logging doubled recorded rows; recalibrate if changed.],
  [HB-8], [Retired], [Deterministic therapy-phrase strip], [Retired 2026-10-03 after zero guardrail hits.],
  [HB-9], [Active], [Low-content reply cap ($lt.eq$ 12 chars, no `?`)], [Model misread "fair" as boundary/offered support; changed 3/6 live drafts.],
  [HB-10], [Retired], [Repeated-prop suppression], [Retired 2026-10-03 after zero guardrail hits.],
  [HB-11], [Active], [Burstiness rendering threshold ($gt.eq$ 0.5)], [Discrete cutoff for prompt wording; cosmetic.],
  [HB-12], [Active], [One silent chat retry + scheduled replay], [Empty completion without an explicit silence action left user turn unanswered.],
  [HB-13], [Active], [Conversational style limits (no em-dash, $lt.eq$ 90 words, 800--3,000 ms)], [Prior drift rendered essay-length replies with multi-minute pacing.],
  [HB-14], [Active], [Deterministic referent normalization (self vs. user)], [27/33 long-term memories stored ambiguous third-person pronouns.],
  [HB-15], [Retired], [Negative-parallelism strip], [Retired 2026-10-03; last intervened 2026-09-11.],
  [HB-16], [Active], [Deterministic background tick pickup (max 2/hour)], [Model-judged pickup declined; ticks remain scheduled wakes.],
  [HB-17], [Active], [Autonomous unprompted-send cap ($lt.eq$ 2 / local day)], [Prevents unbounded self-messaging loops; remove after 2 clean weeks.],
  [HB-18], [Active], [Habit-revision validator clamps ($lt.eq$ 3 mutations)], [Prevents bad proposal from rewriting the entire habit table.],
  [HB-19], [Active], [Adjacent near-duplicate reply suppression ($gt.eq$ 0.75)], [Model emitted two near-identical schedule confirmations in one turn.],
  [HB-20], [Active], [Autonomous conversation cooldown (60 min)], [Sent redundant check-ins 6 and 21 min after live exchange.],
  [HB-21], [Active], [Reminder-creation rule (create on request)], [Strict "explicitly asks" caused model to skip user timer deferral.],
  [HB-22], [Active], [Contact selection gate (2 h silence minimum)], [Wake burst created stray contact goal seconds after inbound message.],
  [HB-23], [Partial], [Assistant-history first-letter lowercasing], [Repetition strip retired 2026-10-03; lowercase render stays until old rows age out.],
  [HB-24], [Active], [System-only sleep/wake state updates], [Model-initiated sleep would desync queued message state.],
  [HB-25], [Active], [Vision semantic schema & URL redaction], [Untrusted image model output cannot enter memory unvalidated.],
  [HB-26], [Active], [Contact-goal silence gate ($gt.eq$ 24 h, 2h/8h/24h backoff)], [Judge verified daily contact goals on stale goodnights.],
  [HB-27], [Retired], [Deterministic silence-goal opener], [Removed 2026-10-01 by the priorities layer.],
  [HB-28], [Active], [Provenance check for recurring yearly rituals], [Model invented standing yearly goodnight ritual from one observation.],
  [HB-29], [Active], [Explicit unavailable-photo response], [11/11 unreadable photo attachments still elicited scene descriptions.],
  [HB-30], [Active], [15 s quiet window for queued ordinary messages], [5 s window split live bursts with 7--13 s typing gaps.],
  [HB-31], [Active], [Typing-paced delivery (300 ms/char, 1--5 s clamp)], [Multi-message bursts sent at machine-speed 43--88 ms gaps.],
  [HB-32], [Active], [Daily priority requires explicit self-ownership], [Model adopted user's personal plans and emotional state as own intents.],
  [HB-33], [Active], [Startup ensures core relationship goal exists], [Declared relationship outcome rather than invented silence-weight curve.],
  [HB-34], [Active], [Message-triggered wake 2--10 min settling delay], [Model replied 2.7 s after wake claiming "just woke up."],
  [HB-35], [Active], [Maintenance habits cannot read chat or send], [Memory-cleanup routine adopted a user errand and messaged the user.],
  [HB-36], [Active], [24 h empty-lookup backoff across background work], [Same unresolvable query recurred across background cycles without new evidence.],
  [HB-37], [Active], [Block repeated autonomous asks (Jaccard $gt.eq$ 0.8) since inbound], [Autonomous task re-delivered reminder verbatim and repeated hourly asks.],
)
#v(12pt)
