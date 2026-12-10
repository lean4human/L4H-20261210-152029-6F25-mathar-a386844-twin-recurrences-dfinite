# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar’s two recurrence conjectures and D-finiteness for OEIS A386844

## Original statement

    For each $n\in\mathbb N$, define the OEIS A386844 sequence by
    
    $$
    a(n)=\sum_{k=0}^{n}\binom{3n+2}{k}\binom{3n-k}{n-k}.
    $$
    
    Do both of the following recurrences hold at every index in the indicated ranges?
    
    $$
    \begin{aligned}
    &3n(2n-1)a(n)+(-353n^2+1009n-672)a(n-1)\\
    &\qquad +(3938n^2-15029n+13872)a(n-2)-399(3n-4)(3n-5)a(n-3)=0
    && (n\geq 3),\\[4pt]
    &n(2n-1)(5n-8)a(n)+(-145n^3+362n^2-264n+63)a(n-1)\\
    &\qquad +3(3n-1)(5n-3)(3n-2)a(n-2)=0
    && (n\geq 2).
    \end{aligned}
    $$
    
    Is the ordinary generating series $A(z)=\sum_{n\geq 0}a(n)z^n\in\mathbb Q[[z]]$ D-finite? Explicitly, does there exist $r\in\mathbb N$ and polynomials $p_0,\ldots,p_r\in\mathbb Q[z]$, at least one of which is nonzero, such that
    
    $$
    \sum_{j=0}^{r}p_j(z)D^j A(z)=0.
    $$
    
    Here $D$ denotes formal differentiation, with $D^0A=A$.

## Source or original work

    The On-Line Encyclopedia of Integer Sequences, A386844, revision 16. Seiichi Manyama entered the sequence on August 5, 2025. The last two FORMULA entries are R. J. Mathar’s conjectures dated November 2, 2026.

## Definitions and assumptions

    The sequence starts at $n=0$, and the sum includes $k=0$ and $k=n$. The conjectures are interpreted from the first index at which all their terms are defined, $n=3$ and $n=2$, respectively. The binomial arguments and the sequence indices are natural numbers. In each recurrence, cast $n$ and the sequence values to $\mathbb Z$ before evaluating the signed expression. In the differential equation, cast the sequence values to $\mathbb Q$ and embed the polynomials in $\mathbb Q[[z]]$.
