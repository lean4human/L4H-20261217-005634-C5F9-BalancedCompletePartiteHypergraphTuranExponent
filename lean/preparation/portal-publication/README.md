# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős Problem 1158 on the Turán exponent for complete balanced partite hypergraphs

## Original statement

    Is it true that for every pair of integers $t,r\ge 2$ and every real $\varepsilon>0$, there is an integer $N=N(t,r,\varepsilon)$ such that for every integer $n\ge N$,
    
    $$\operatorname{ex}_t(n,K_t(r)) \ge n^{\,t-r^{1-t}-\varepsilon}.$$

## Source or original work

    T. F. Bloom, Erdős Problem 1158, main question. The entry cites item 3.65 of Some of Paul’s Favorite Problems (Budapest, 1999). See also Paul Erdős’s 1964 paper, Theorem 1 and the paragraph before the references.

## Definitions and assumptions

    The hypergraph $K_t(r)$ has $t$ disjoint vertex classes of size $r$. Its edges are all sets obtained by choosing exactly one vertex from each class. The extremal number $\operatorname{ex}_t(n,K_t(r))$ is the maximum number of edges in a simple $t$-uniform hypergraph on exactly $n$ vertices that contains no copy of $K_t(r)$ as a subhypergraph. The host may be any $t$-uniform hypergraph, and a copy may have extra host edges among its vertices.
