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

## Source attribution

Authors: Matteo Bertuzzo, Alberto Ravagnani, Eitan Yaakobi

Location: §3, Conjecture 3.2, p. 5. §2 states Problem A on p. 3 and Problem B on p. 4. The simplex construction and Theorem 3.1 start on p. 4.

Bertuzzo, Ravagnani, and Yaakobi posed Conjecture 3.2 in arXiv:2603.06489v1. Their Theorem 3.1 computes the simplex mean. TrureTuring’s fixed Lean theorem SimplexCoverageOptimality.result proves the comparison with all full-rank competitor matrices at simplex length.

Previous manuscript commit: `4312cdee22dc63f0e6bf61d5467c4cd1093ea8a2`

## 中文题面

设 $K$ 为有 $q$ 个元素的有限域，$k\ge 2$，并令 $n=(q^k-1)/(q-1)$。从 $K^k$ 的每个一维子空间各取一个非零代表元作列，得到单纯形码生成矩阵 $S\in K^{k\times n}$。对矩阵 $M$，独立、均匀且有放回地抽取其列位置。令 $T_M$ 为抽到的列首次张成 $K^k$ 时的抽取次数。证明对每个秩为 $k$ 的矩阵 $G\in K^{k\times n}$，均有 $\mathbb{E}[T_S]\le \mathbb{E}[T_G]$。
