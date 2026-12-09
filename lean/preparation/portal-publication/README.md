# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fixed-parameter tractability of universal increasing-root recognition by the largest prime divisor

## Original statement

    Is universal increasing-root recognition fixed-parameter tractable with respect to $P^+(n)$, the largest prime divisor of the permutation length $n$? Equivalently, do there exist a single deterministic decision algorithm, a computable function $f\colon\mathbb{N}\to\mathbb{N}$, and a constant $c\in\mathbb{N}$ such that, for every permutation of length $n\ge 2$, the algorithm decides whether the permutation admits an increasing $k$-root for every nontrivial proper divisor $k$ of $n$ within $f(P^+(n))\,n^c$ time?

## Source or original work

    Mathilde Bouvel, Guillaume Fertin, and Stéphane Vialette, Equitable Increasing Decompositions of Permutations, arXiv:2612.05879v1 (3 December 2026). §5.1, printed and PDF p. 32, question immediately after the proof of Corollary 5.3.

## Definitions and assumptions

    The input is an arbitrary permutation of $[n]$ with $n\ge 2$. An increasing $k$-root is a partition of the positions into $k$ subsequences of length $n/k$, each strictly increasing in value when read in position order. Only divisors with $1<k<n$ are tested, so the universal condition holds vacuously at prime lengths. The length-one permutation also satisfies the condition and can be accepted in constant time.
