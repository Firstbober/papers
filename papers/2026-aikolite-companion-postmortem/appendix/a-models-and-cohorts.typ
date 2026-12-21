#import "../../../templates/preprint.typ": booktabs

= Model, Routing, and Cohort Provenance

Table A.1 documents the non-secret model identifiers, OpenRouter host routing constraints, sampling parameters, and token/reasoning budgets recorded in the production runtime configuration and dated evaluation logs.

#v(12pt)
#text(size: 9pt)[*Table A.1:* Non-secret model, routing, and cohort provenance across Aikolite's main-line development.]
#v(6pt)
#booktabs(
  columns: (1.5fr, 1.2fr, 1.5fr, 1.8fr),
  align: (left, left, left, left),
  text-size: 8.2pt,
  inset: (x: 5pt, y: 4.5pt),
  header: ([Model Identifier], [Stage / Role], [Sampling & Budgets], [Routing / Cohort Notes]),
  [`deepseek/deepseek-v4-flash-0731`], [Primary, baseline, structured stages, pinned judge], [Chat: `max_tokens=12288`, `reasoning=8192`, `T=1.05`, `top_p=0.95`. Structured: `T=0.15`, `top_p=0.9`.], [Habit evaluation raised 300 $arrow.r$ 8,192 after 14 truncated reviews at 5,153--6,074 tokens.],
  [`google/gemma-4-31b-it`], [Live chat-stage trial], [`T=1.0`, `top_p=0.95`, `top_k=64`], [Pinned `order=["relace", "modelrun"]`, `ignore=["deepinfra", "parasail", "novita"]` after 2026-09-28 latencies (DeepInfra avg 29.7 s / max 87.9 s, Parasail 37.1 s, Novita 42.2 s, CoreWeave 22.2 s).],
  [`generation_policy = "provider_default"`], [Operational trial\ (Oct 6, 2026)], [Omitted `max_tokens` & reasoning controls], [Preserved model, routing, sampling, and delivery rails.],
  [`inclusionai/ling-3.0-flash`], [Thought & hobby stage], [`max_tokens=1024`, `effort="low"`, `T=0.15`, `top_p=0.9`], [Used for bounded virtual cooking steps.],
  [`z-ai/glm-5.3-flash`], [Vision/image analysis; Chat A/B Arm B], [Image: `max_tokens=1024`, `T=0.1`. Chat A/B: `T=1.0`, `top_p=0.95`, `min_p=0.05`.], [Strict JSON schema validation & URL scrubbing (HB-25).],
  [`bge-small` (8-bit quantized) $arrow.r$ `google/gemini-embedding-2`], [Long-term (L3) vector embeddings (384 $arrow.r$ 3,072 dim)], [Single-string HTTP requests; fingerprinted NGT namespace], [Migrated 2026-10-04 via OpenRouter `google-vertex/global` & `eu`. Frozen 64-doc / 96-query benchmark: Recall\@1 = MRR = nDCG\@10 = 1.0.],
  [`convaiinnovations/laya`], [Decision-tier sidecar (shelved)], [399-item v1 ledger (241 train / 158 val)], [Stock 0.574; fine-tuned 0.968 matched majority dummy baseline; never wired into production.],
)
#v(12pt)
