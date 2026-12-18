# Erdős 364 · A polynomial lower bound for the span of three powerful numbers

**Evan Sinclair Smith** · [Statement](Challenge.lean) · [Proof](Solution.lean) · [Metadata](formalization.yaml)

A positive integer is powerful if the square of every prime factor divides it. Let $n_1,n_2,\ldots$ be the positive powerful numbers in increasing order. There exists a single real $c>0$ such that

$$n_{k+2}-n_k>n_k^c \qquad (k\ge 1).$$

This answers the polynomial question on [page 31 of Erdős (1976)](https://users.renyi.hu/~p_erdos/1976-39.pdf#page=7). The proof supplies no numerical value for $c$. Three consecutive powerful integers would have span two, so their first term would be below $2^{1/c}$. Whether any such triple exists remains open.

## What the formal statement means

The sole [Comparator target](comparator.json) is `Erdos364.erdos_364.variants.strong`. Its definitions and statement follow [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/ErdosProblems/364.lean). Lean's finite set of prime factors of zero is empty, so this enumeration starts with zero. Its extra case is $4-0>0^c$. The remaining indices agree with the positive sequence above.

The Challenge imports Mathlib alone. Its deliberate `sorry` marks the statement for comparison. The Solution defines the predicates independently and proves the theorem without importing the Challenge.

## Argument and provenance

For a triple of powerful numbers $x,x+a,x+b$ with $0<a<b$, a bound for systems of linear forms controls $x$ in terms of $b$ outside an exceptional equation. On that equation, divisibility either bounds $x$ or confines $a/b$ to a fixed finite set. A second application handles each such ratio. Taking a maximum over finitely many constants gives uniformity across all triples.

This repository contains the development adapted from the [v1.1.1 proof](https://github.com/evnsnclr/solved-conjectures/blob/230c07602d930bbb25d6ec1ff9d04f52cf21259c/results/erdos-364-strong/PROOF.md). It includes the 646 OpenAI modules needed for [the linear forms theorem](OAI/NumberTheory/Vojta/Unbounded/LinearForms/Bounds.lean). Earlier [Left to Solve work](https://lefttosolve.com/p/Erdos364.erdos_364.variants.strong) includes the finite-ratio reduction by @0thomas. No priority claim is made.

Evan Sinclair Smith selected the question and directed the work. OpenAI Codex developed the argument, wrote Lean proofs, performed internal review and prepared this port. The [collection](https://github.com/evnsnclr/solved-conjectures/tree/main/results/erdos-364-strong) also acknowledges Anthropic Claude Code for research assistance. No independent human peer review is claimed.

## Reproducing the comparison

The earlier release and local comparison used Lean 4.34.1. This port uses Lean 4.35.0 and the [pinned Mathlib revision](lakefile.toml). In a clean Linux checkout with Git, elan, Python 3, bubblewrap and working user namespaces, run

```bash
set -o pipefail
bash scripts/test-linux.sh 2>&1 | tee ../erdos364-linux.log
```

The script retrieves dependencies, builds the arithmetic input and both modules, then runs the template Comparator driver. The [manual workflow](.github/workflows/palomar-preflight.yml) runs Palomar's mechanical preflight on the selected commit. Neither check registers the result. The [earlier certificate](https://github.com/evnsnclr/solved-conjectures/releases/tag/v1.1.1) covers the earlier proof export only.

See [LICENSE](LICENSE) and [NOTICE](NOTICE) for Apache-2.0 terms and third-party credits.

## Submission note

This commit changes only this file. It was made on 18 December 2026 to submit the package to Palomar again, after the submission of 15 December passed verification and review but did not register. The Lean sources and build files are those of commit `8c47a43`.
