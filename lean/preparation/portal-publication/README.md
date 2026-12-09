# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bernards–Gühne conjecture on the sharp classical hybrid bound for nonlocality depth (Eq. 28)

## Original statement

    Let $n=k+m$ with integers $k,m>1$. Each of the $n$ parties has two measurement settings, labelled $1$ and $2$, and outcomes in $\{-1,1\}$. For a setting string $s$, let $E(s)$ be the expectation of the product of all $n$ outcomes. Define
    
    $$F_n(E)=\sum_{\ell=1}^{n}(-1)^{1+\lceil\ell/2\rceil}\ell\sum_{s\in\{1,2\}^{n},\,|\{i:s_i=2\}|=\ell} E(s).$$
    
    For the classical $(k,m)$ hybrid model, is the maximum of $F_n(E)$ exactly $n2^{n-2}$ for every such pair $(k,m)$? This asks for a universal upper bound and an attaining model for each pair. Appendix C exhibited attainment for all these pairs and proved the upper bound when $m=2$. The paper checked the bound numerically through $20$ parties and conjectured the upper bound in general.

## Source or original work

    Bernards and Gühne, Bell inequalities for nonlocality depth, arXiv:2205.04250v2, §III.F, Eq. (28) (PDF p. 5), and §V (PDF p. 8). Hybrid models are defined in §II and partial results are in Appendix C.

## Definitions and assumptions

    The hybrid model is the convex hull over all partitions into two cells of sizes $k$ and $m$ and over hidden-variable strategies local between cells. Communication within each cell is allowed. In a fixed partition, deterministic strategies have cell outcome products $A:\{1,2\}^{k}\to\{-1,1\}$ and $B:\{1,2\}^{m}\to\{-1,1\}$, with $E(x,y)=A(x)B(y)$. The symmetry of $F_n$ under party relabelling and its linearity reduce the maximum to those deterministic strategies for any one such partition.
