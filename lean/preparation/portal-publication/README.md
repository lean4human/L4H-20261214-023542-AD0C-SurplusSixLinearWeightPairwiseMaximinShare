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
