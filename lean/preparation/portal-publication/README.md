# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A Linear-Weight Surplus-Six Family for Pairwise Maximin Share

## Original statement

    Construct an explicit family of positive integer additive valuation profiles, one for every integer $n\ge 3$ with exactly $n$ agents and $m=n+6$ indivisible goods. In each profile all agents must rank the goods strictly, and every two agents must induce different rankings. The valuation matrix must have row rank $n$ over $\mathbb{R}$. The largest individual weight must be $O(m)$ with a single constant for the whole family. Every complete allocation of each profile must have a pairwise maximin share (PMMS) score at most $78/79$. The family must include $n=4$ and $n=5$.

## Source or original work

    Haoyu Wu, Zhe Hou, and Jin Song Dong. Sharp Nonexistence Threshold and Constant-Surplus Lifting for Pairwise Maximin Share. arXiv:2612.14349v1, 9 December 2026. Section 6, fourth open question, final branch, PDF pages 7–8.

## Definitions and assumptions

    A complete allocation $A=(A_i)_i$ is a labelled partition of the goods with empty bundles allowed. Agent $i$ has value $v_i(S)=\sum_{g\in S}w_{ig}$ with $w_{ig}\in\mathbb{Z}_{>0}$. For an ordered pair $i\ne j$, set $S=A_i\cup A_j$ and $b_{ij}=\max_{T\subseteq S}\min\{v_i(T),v_i(S\setminus T)\}$. The pair contributes $1$ if $b_{ij}=0$, and otherwise contributes $\min\{1,v_i(A_i)/b_{ij}\}$. The score of $A$ is the minimum of these contributions. The optimal score of the profile is the maximum over complete allocations.

## Source attribution

Authors: Haoyu Wu, Zhe Hou, Jin Song Dong

Location: Section 6, fourth open question, final branch. PDF page 7, right column, to page 8, left column, immediately before Generative AI Usage Disclosure.

Wu, Hou and Dong pose the question. Their Theorem 5 supplies a full-rank distinct-strict family with a weaker barrier at zero padding. Their Corollary 2 reports separate cloning witnesses. The construction uses the last two rows of Paul Gölz’s nine-good example, as reproduced in Appendix B.1 of Wu, Hou and Dong.

Previous manuscript commit: `bd28d85581c432dc2559cd6faa8efcc26d83a4c9`

## 中文题面

构造一族显式的正整数可加估值。对每个整数 $n\ge 3$，给出一个恰有 $n$ 名参与者和 $m=n+6$ 件不可分物品的实例。每名参与者对物品给出严格排序，任意两名参与者的排序均不同。估值矩阵在 $\mathbb{R}$ 上的行秩为 $n$。最大单项权重为 $O(m)$，且全族共用一个常数。每个实例的任意完整分配的成对极大极小份额（PMMS）得分至多为 $78/79$。所构造的族须包含 $n=4$ 和 $n=5$。
