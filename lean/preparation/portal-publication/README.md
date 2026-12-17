# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do the two running maxima agree at every cutoff? (Erdős problem 878)

## Original statement

    For a positive integer $n$, let $f(n)$ be the sum, over the distinct prime divisors $p$ of $n$, of the largest power of $p$ at most $n$.
    
    $$
    f(n)=\sum_{\substack{p\mid n\\p\ \text{prime}}}p^{\lfloor\log_p n\rfloor}.
    $$
    
    Let $\mathcal{A}_n$ be the collection of finite sets $A$ of pairwise coprime integers $a$ with $2\le a\le n$ such that every prime divisor of each $a$ divides $n$. The empty set is allowed. Define
    
    $$
    F(n)=\max_{A\in\mathcal{A}_n}\sum_{a\in A}a.
    $$
    
    For each natural number $x\ge 2$, define
    
    $$
    m(x)=\max_{1\le n<x} f(n),\qquad
    M(x)=\max_{1\le n<x} F(n).
    $$
    
    Do the two maxima agree at every such cutoff?
    
    $$
    \forall x\in\mathbb{N},\quad x\ge 2\ \Longrightarrow\ m(x)=M(x).
    $$

## Source or original work

    Paul Erdős. On two unconventional number theoretic functions and on some related problems. Calcutta Mathematical Society, Diamond-cum-Platinum Jubilee Commemoration Volume, Part I (1984), pp. 113–121. Printed p. 114 (PDF p. 2), equation (6), specifically the phrase “(or even for all x)” in the next sentence. The arithmetic functions are defined on printed p. 113 and the running maxima at the top of printed p. 114. The volume heading gives 1983 and the paper records receipt on 20 November 1983.

## Definitions and assumptions

    The empty set has sum zero, so $f(1)=F(1)=0$. Each cutoff $x\ge 2$ indexes the nonempty initial segment of positive integers through $x-1$.
