# Research Papers

Source-of-truth Typst manuscripts and redacted replication artifacts by **Szczepan Szpilczyński**.

## Papers

| Slug | Title | DOI | Status |
|---|---|---|---|
| [`2026-aikolite-companion-postmortem`](papers/2026-aikolite-companion-postmortem/) | *An Autobiographical Post-Mortem of a Continuous LLM Companion* | [`10.5281/zenodo.25500049`](https://doi.org/10.5281/zenodo.25500049) | Preprint (`v1`) |

## Local Build

Install [Typst](https://typst.app) and compile any paper from the repository root:

```bash
typst compile --root . papers/2026-aikolite-companion-postmortem/main.typ dist/2026-aikolite-companion-postmortem.pdf
```

## Zenodo & arXiv Workflow

1. **GitHub Actions** automatically compiles every `papers/*/main.typ` on pushes to `main` and attaches PDFs to tagged releases (`v*` or `*-v*`).
2. **Zenodo:** Because this repository hosts multiple papers, upload each paper's compiled PDF and redacted artifact bundle to Zenodo individually so each paper receives its own dedicated DOI.
3. **arXiv (optional):** arXiv does not natively compile `.typ` sources. Upload the Typst-compiled PDF (or a LaTeX conversion) to arXiv, cite the Zenodo DOI in the arXiv comments, and add the arXiv ID under Zenodo's *Related works* (`isIdenticalTo` / `isSupplementTo`).

## License

Unless otherwise noted in a paper directory, manuscripts and documentation in this repository are licensed under [CC BY 4.0](LICENSE).
