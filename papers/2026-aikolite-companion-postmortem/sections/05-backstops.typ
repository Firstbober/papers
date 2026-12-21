#import "../../../templates/preprint.typ": booktabs

= Model-Compensation Backstops and the Emergence Paradox

Beginning with the August 31 concession in Phase 2 (Section 4.1), whenever a deployed LLM could not be trusted with a behavioral or correctness rule, Aikolite recorded a deterministic safeguard in its _Hardcoded Backstops Register_ (HB-1--HB-37; 32 active when the experiment ended, 5 retired or superseded: HB-5, HB-8, HB-10, HB-15, HB-27, plus partial retirement of HB-23). Together, these 37 safeguards form an empirical taxonomy of how current LLMs fail in continuous companion operation, summarized in Table 3 and listed in full in Appendix B (Table B.1).

#figure(
  booktabs(
    columns: (1.8fr, 0.5fr, 1.5fr, 2.2fr),
    align: (left, right, left, left),
    text-size: 8.5pt,
    header: ([Failure Pattern], [Count], [Backstop IDs], [Representative Production Failure]),
    [Epistemic & Perceptual Fabrication], [5], [HB-1, 2, 25, 28, 29], [Described unseen scenes on 11/11 unreadable photo attachments (HB-29).],
    [Identity, Referent & Scope Bleed], [3], [HB-14, 32, 35], [Memory cleanup adopted a user errand and messaged the user (HB-35).],
    [Register, Pacing & Delivery Breakdown], [12], [HB-5, 8--10, 12, 13, 15, 19, 21, 23, 30, 31], [Multi-message bursts sent at 43--88 ms gaps (HB-31).],
    [Temporal & Initiative Pathology], [11], [HB-16--18, 20, 22, 26, 27, 33, 34, 36, 37], [Redundant check-ins 6 and 21 min after live chat (HB-20).],
    [Structural, World & Harness Rules], [6], [HB-3, 4, 6, 7, 11, 24], [Model-initiated sleep risked desyncing message queue (HB-24).],
  ),
  caption: [Five empirical LLM failure patterns synthesized from Aikolite's 37 hardcoded safeguards (HB-1--HB-37).],
) <tab-archetypes>

*Epistemic and Perceptual Fabrication.* Models routinely fabricated plausible details when real signals were absent. On October 2, all 11 Telegram photo analyses failed as unreadable attachments, yet chat replies still described unseen scenes (HB-29). Models reported wrong reminder times ("fires at 18:02" for an 18:37 result, HB-1), invented standing yearly goodnight rituals from a single observation (HB-28), and falsely acknowledged _"I'll remember that"_ without saving anything to memory.

*Identity, Referent, and Scope Bleed.* In production logs, 27 of 33 long-term memories stored ambiguous third-person pronouns rather than distinct self versus user referents (HB-14). During daily priority planning, the model adopted the user's personal plans and emotional state as its own daily intentions (HB-32), requiring explicit self-ownership checks. Worse, a memory-cleanup routine adopted a user errand and sent user-facing messages outside its intended role (HB-35). Through the lens of the *Self-Memory System* @conway2000construction, these breakdowns reflect the absence of a coherent _working self_ gating autobiographical retrieval and goal ownership.

*Register, Pacing, and Delivery Breakdown.* Models misread minimal acknowledgments like "fair" as emotional boundaries requiring support offers (HB-9), emitted near-duplicate schedule confirmations in one turn (HB-19), shipped multi-message bursts at machine speed (43--88 ms gaps, HB-31), and slipped into prose when persona guidance conflicted with a structured work-report format.

*Temporal and Initiative Pathology.* Without deterministic cooldowns, autonomous scheduling sent redundant check-ins 6 and 21 minutes after a live conversation (HB-20), created stray contact goals seconds after an incoming message (HB-22), verified daily contact goals using stale goodnights under multi-day silence (HB-26), repeated identical unresolvable web queries on every background cycle (HB-36), and replied 2.7 seconds after a message-triggered wake while claiming _"just woke up"_ (HB-34). In *Mind Perception Theory* @gray2007dimensions @gray2012feeling, pairing high structural _Agency_ (schedules, tools, memory) with such misfiring _Experience_ cues produces an uncanny, mechanical impression.

*The Emergence Paradox.* Every hardcoded safeguard eliminated a glaring, trust-breaking defect. Yet each deterministic clamp, cooldown, format filter, and scope boundary also narrowed the model's freedom to act. While superficial social cues can trigger short-term mindless anthropomorphism @nass2000machines, 11 weeks of everyday interaction shift the user into deeper predictive and effectance scrutiny @epley2007seeing, where deterministic guardrails become transparently mechanical and pull the system further from emergent personhood toward a guarded state machine.
