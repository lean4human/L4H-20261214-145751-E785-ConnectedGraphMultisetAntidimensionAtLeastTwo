# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A lower bound of two for multiset antidimension

## Original statement

    Let $G$ be a finite simple connected graph with vertex set $V(G)$ and at least three vertices. For a nonempty proper subset $S$ of $V(G)$, let $m_S(v)$ be the multiset of shortest-path distances $d_G(v,s)$ for $s\in S$, with one entry for each vertex of $S$. For $v\in V(G)\setminus S$, define
    $$C_S(v)=\{w\in V(G)\setminus S : m_S(w)=m_S(v)\}.$$
    The multiset antidimension is
    $$\kappa(G)=\max_{\varnothing\ne S\subsetneq V(G)}\ \min_{v\in V(G)\setminus S}|C_S(v)|.$$
    
    Must $\kappa(G)\ge 2$ for every such graph $G$? Equivalently, must there be a nonempty proper subset $S$ for which every class outside $S$ has at least two vertices?

## Source or original work

    Estrada-Moreno and coauthors, study of multiset anonymity in social graphs, first arXiv version, 2025. Section Six, second item, with the order restriction from Section Three, subsection One.

## Definitions and assumptions

    The graph is undirected, has no loops or multiple edges, is connected, and satisfies $|V(G)|\ge 3$. Each candidate set obeys $\varnothing\ne S\subsetneq V(G)$.
