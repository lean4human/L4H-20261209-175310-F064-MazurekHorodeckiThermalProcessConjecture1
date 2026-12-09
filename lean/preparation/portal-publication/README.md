# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mazurek–Horodecki Conjecture 1 on factorization and self-duality of extreme thermal processes

## Original statement

    Let $d\ge 2$ and let $g=(g_0,\ldots,g_{d-1})$ be positive Gibbs weights with $g_i\le g_0$ for all $i$. The thermal processes for $g$ form the polytope
    
    $$
    \mathrm{TP}(g)=\{T\in\mathbb{R}^{d\times d}: T_{ij}\ge 0\ \text{for all }i,j,\ \sum_i T_{ij}=1\ \text{for all }j,\ Tg=g\}.
    $$
    
    Let $A,B,C$ be extreme points of $\mathrm{TP}(g)$ with $C=AB$. Suppose each of $A$ and $B$ fixes at least one level, and suppose $C$ admits no direct-sum decomposition into extreme thermal processes on lower-dimensional sets of levels. Prove or disprove that $C$ fails self-duality, meaning that $C_{ij}g_j\ne C_{ji}g_i$ for at least one pair of levels $i,j$.

## Source or original work

    Paweł Mazurek and Michał Horodecki, Decomposability and convex structure of thermal processes, New Journal of Physics 20 (2018), 053040, doi:10.1088/1367-2630/aac057. arXiv:1707.06869v2, 30 April 2018. arXiv:1707.06869v2, §IV.B “Detailed balance symmetry”, Conjecture 1, p. 6, left column. The explanation of the direct-sum exclusion continues on p. 7.

## Definitions and assumptions

    The same Gibbs weights are used for all three matrices. They may be scaled by a common positive constant. For a thermal process $T$, fixing level $k$ is equivalent to $T_{kk}=1$. For extreme $C$, the excluded direct sum exists exactly when the levels can be partitioned into two nonempty sets with both cross-blocks of $C$ zero. Self-duality means $C=DC^{\mathsf{T}}D^{-1}$ with $D=\operatorname{diag}(g)$.
