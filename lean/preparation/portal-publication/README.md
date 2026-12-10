# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bertuzzo–Ravagnani–Yaakobi Conjecture 3.2 on optimal coverage depth of simplex codes

## Original statement

    Let $K$ be a finite field with $q$ elements and let $k\ge 2$. Set $n=(q^k-1)/(q-1)$. Let $S\in K^{k\times n}$ be a simplex generator obtained by choosing one nonzero representative of each one-dimensional subspace of $K^k$ as a column. For a matrix $M$, draw its column positions independently and uniformly with replacement. Let $T_M$ be the first number of draws at which the sampled columns span $K^k$. Prove that every rank-$k$ matrix $G\in K^{k\times n}$ satisfies $\mathbb{E}[T_S]\le \mathbb{E}[T_G]$.

## Source or original work

    Matteo Bertuzzo, Alberto Ravagnani, and Eitan Yaakobi, The DNA Coverage Depth Problem: Duality, Weight Distributions, and Applications, arXiv:2603.06489v1 (2026). DOI 10.48550/arXiv.2603.06489. §3, Conjecture 3.2, p. 5. §2 states Problem A on p. 3 and Problem B on p. 4. The simplex construction and Theorem 3.1 start on p. 4.

## Definitions and assumptions

    The competing matrix $G$ can contain zero columns, repeated columns, and distinct columns that are nonzero scalar multiples. Every column position has probability $1/n$ on each draw, including positions containing zero or copies of other columns.
