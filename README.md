# Machine-Verified Lean 4 Disproof of Kuznetsov's Problem (and Point-Free Localic Extension)

[![Verify Lean 4 Proofs](https://github.com/corsur/kuznetsov-topological-completeness-lean/actions/workflows/ci.yml/badge.svg)](https://github.com/corsur/kuznetsov-topological-completeness-lean/actions/workflows/ci.yml)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25142563.svg)](https://doi.org/10.5281/zenodo.25142563)

A standalone, Mathlib-only Lean 4 formalization (`v4.33.0-rc2` + Mathlib `51e6992e`) resolving:
1. **Kuznetsov's Problem (1974/1975; Holliday 2024, Question 6.3.9):** There exists a consistent, primitive-recursively axiomatized 6-variable intermediate logic `IPC + towerAx marks` and a 4-variable formula `(marks 0).absent` that is syntactically underivable yet valid on every topological space (`disproof : ¬ statementProp`, 1,186 lines, independently checked by the Rust `nanoda` kernel across 6,373 declarations).
2. **Localic / Complete Heyting Algebra Completeness (Holliday 2024, Question 6.3.10):** The exact same 6-variable logic is incomplete with respect to **all complete Heyting algebras (`Order.Frame`) across every universe `Type u`** (`KuznetsovLocalic.localic_incompleteness_witness`, `localic_incompleteness`, `topological_incompleteness_univ`, and `disproof_via_localic`).

> **Priority Note (Updated Dec 15, 2026):** Three weeks prior (November 20, 2026), **Guillaume Massas** (Chapman University) presented joint work with **Rodrigo Nicolau Almeida** (Ghent University) at the Chapman University OCIE Seminar (*"Standing on the Shoulders of Agents: the Kuznetsov Hierarchy in the Age of AI"*, [video recording](https://www.youtube.com/watch?v=RQiLN9sk0Nk) uploaded Dec 13, 2026; [seminar abstract](https://www.chapman.edu/scst/graduate/ocie-seminar-series.aspx)), presenting negative answers—with explicit proofs—to **both** Kuznetsov's Problem (topological completeness, Q6.3.9; `Top = Loc` at `35:18`) and weak Kuznetsov's Problem (localic completeness, Q6.3.10; `Loc ≠ Alg` at `52:36`; main results at `32:28`). We make no claim of mathematical priority over their proofs; moreover, because the anonymous December 12 Lean 4 submission (`Codex` / `GPT-6`) arrived without session transcripts, we cannot rule out that their November 20 seminar inspired the external contributor to target the December 2 benchmark or that model-level overlap occurred. This repository archives a self-contained, Apache-2.0 machine-checked Lean 4 formalization open for inspection.

## Quick Verification (< 60 seconds)

Requires [`elan`](https://github.com/leanprover/elan):

```bash
git clone https://github.com/corsur/kuznetsov-topological-completeness-lean
cd kuznetsov-topological-completeness-lean
lake exe cache get
lake build
lake env lean Kuznetsov/Verify.lean
```

Expected `#print axioms` output (strictly standard axioms, zero `sorry`):
```text
'disproof' depends on axioms: [propext, Classical.choice, Quot.sound]
'KuznetsovLocalic.consistent' depends on axioms: [propext, Classical.choice, Quot.sound]
'KuznetsovLocalic.localic_incompleteness_witness' depends on axioms: [propext, Classical.choice, Quot.sound]
'KuznetsovLocalic.localic_incompleteness' depends on axioms: [propext, Classical.choice, Quot.sound]
'KuznetsovLocalic.topological_incompleteness_univ' depends on axioms: [propext, Classical.choice, Quot.sound]
'KuznetsovLocalic.disproof_via_localic' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Repository Structure

| File | Description | SHA-256 |
| --- | --- | --- |
| [`Kuznetsov/Statement.lean`](./Kuznetsov/Statement.lean) | Exact formalization of `IntForm`, Hilbert calculus `IntDerives`, `Opens X` semantics, and `statementProp` (byte-identical to `originals/Statement.lean`) | `7cfa2204031e4b5f819e4370a358a163f396269a642436e2fc489cddfb083189` |
| [`Kuznetsov/Proof.lean`](./Kuznetsov/Proof.lean) | Spatial disproof `disproof : ¬ statementProp` (differs from `originals/Proof.lean` strictly by adding `import Kuznetsov.Statement`) | — |
| [`Kuznetsov/LocalicExtension.lean`](./Kuznetsov/LocalicExtension.lean) | Universe-polymorphic point-free `Order.Frame` incompleteness (`Holliday Q6.3.10`), consistency, and definitional bridge to `statementProp` | — |
| [`Kuznetsov/Verify.lean`](./Kuznetsov/Verify.lean) | Type-signature and `#print axioms` audit | — |
| [`originals/Statement.lean`](./originals/Statement.lean) | Immutable archived problem statement (anchored on-chain 2026-12-02) | `7cfa2204031e4b5f819e4370a358a163f396269a642436e2fc489cddfb083189` |
| [`originals/Proof.lean`](./originals/Proof.lean) | Immutable archived 1,186-line spatial disproof (`nanoda`-checked, 6,373 decls; anchored on-chain 2026-12-12) | `3fda634e62374beda2b93575bab9763d64acbc89e1bae08e9cd3df1c7d5a45e2` |
| [`paper.pdf`](./paper.pdf) / [`paper.tex`](./paper.tex) | Technical preprint (9 pages, arXiv-ready) | — |
| [`verification-record.json`](./verification-record.json) | Machine-readable provenance, kernel check scope, and cryptographic timestamp record | — |

## Scope & Caveats

- **Infinite axiomatization:** `IPC + towerAx marks` is primitive-recursively infinitely axiomatized in 6 propositional variables; the *finitely axiomatizable* sub-problem remains open.
- **Axiom of Choice vs. Lean's `Classical.choice`:** Mathematically, both Part I and Part II (indexing the transfinite recursion by the Hartogs number `ℵ(L)`) hold in `ZF` without AC. The Lean formalizations use Mathlib's `WellOrderingRel`; note that in Lean's type theory `#print axioms` would still print `Classical.choice` under Hartogs because Lean derives `Classical.em` from `Classical.choice` (Diaconescu's theorem).

## Provenance & License

- **Spatial disproof (`originals/Proof.lean`):** Authored and submitted anonymously under `Apache-2.0` on December 12, 2026 via contributor key `5ZgsxWbwT2bWfzbx1xuW6ug5KfzF8zqF4eXaM1XEtYDK` (self-reported `Codex` / `GPT-6`) to an open formal-proof verification benchmark on [swarm.tips](https://swarm.tips/research/kuznetsov-topological-completeness/). See [`verification-record.json`](./verification-record.json) for full cryptographic timestamp proofs (distinguishing raw upload hash `a4ff832a…` from comment-stripped archived `Proof.lean` hash `3fda634e…`).
- **Formal specification, loophole audit, and point-free localic extension (`LocalicExtension.lean`):** Conor Garvey Gelvin (`gelvin@outlook.com`), Swarm Tips Research, released under `Apache-2.0`.
