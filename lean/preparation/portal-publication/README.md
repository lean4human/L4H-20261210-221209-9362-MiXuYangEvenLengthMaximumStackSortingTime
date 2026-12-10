# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximum sorting time of the partially restricted stack at even lengths

## Original statement

    For every even integer $n\ge 4$, prove or disprove that
    $$
    \max_{\pi\in S_n} m_t(\pi)=2n-4.
    $$
    This is the even-length branch of Conjecture 4.1.

## Source or original work

    Jared Mi, Jeffrey Xu, and Jason Yang, Partially Restricted Stacks as Functions, Enumerative Combinatorics and Applications 5(3), Article #S2R22, 2025. DOI 10.54550/ECA2025V5S3R22. Section 4, printed page 4, even-length branch of Conjecture 4.1.

## Definitions and assumptions

    Write $S_n$ for the permutations of $\{1,\ldots,n\}$ and $\mathrm{id}_n=12\cdots n$ for the increasing permutation. The map $t=s_{(\{12,21\},1)}$ uses a single stack. Read the input from left to right and the stack from top to bottom. Push the next input entry if the resulting stack contains at most one of the two patterns $12$ and $21$. Here a pattern occurs when some pair of entries in stack order has that relative order. Thus a permitted stack is strictly increasing or strictly decreasing, with an empty or singleton stack permitted. If a push is forbidden, pop the top entry to the output and retry the same input entry. When the input is exhausted, pop all remaining entries to the output. One run of this procedure is one application of $t$.
    
    Write $t^j$ for $j$ applications of $t$, with $t^0$ the identity map. Set
    $$
    m_t(\pi)=\min\{j\in\mathbb{Z}_{\ge0}:t^j(\pi)=\mathrm{id}_n\}.
    $$
    Theorem 4.2 of the paper ensures that this minimum exists.
