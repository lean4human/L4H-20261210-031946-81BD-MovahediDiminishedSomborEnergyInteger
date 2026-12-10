# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nonintegrality of diminished Sombor energy (Movahedi, Conjecture 5.1)

## Original statement

    Let $G=(V,E)$ be a finite simple graph with vertex set $V=\{v_1,\ldots,v_n\}$ and $n\ge 1$. Write $d_i$ for the degree of $v_i$. The diminished Sombor matrix is the real symmetric matrix given by
    
    $$
    (M_{\mathrm{DS}}(G))_{ij} =
    \begin{cases}
    \dfrac{\sqrt{d_i^2+d_j^2}}{d_i+d_j} & \text{if } v_i v_j\in E,\\
    0 & \text{otherwise}.
    \end{cases}
    $$
    
    Let $\lambda_1,\ldots,\lambda_n$ be its eigenvalues, counted with multiplicity, and let $E_{\mathrm{DSO}}(G)=\sum_{i=1}^n|\lambda_i|$ be its diminished Sombor energy. Conjecture 5.1 asserts that for every such graph $G$, $E_{\mathrm{DSO}}(G)\notin\mathbb{Z}$.

## Source or original work

    Fateme Movahedi (2025), arXiv:2508.06531v1, Conjecture 5.1 on p. 19. The definitions appear on pp. 1–2.

## Definitions and assumptions

    The vertex set is finite and has positive cardinality. The graph is simple and undirected. It may be disconnected or edgeless. On an edge, both incident degrees are positive.
