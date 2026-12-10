# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Englander's Conjecture XIV on cubic remainders of OEIS A081215

## Original statement

    For every integer $n>2$, let $a(n)$ be the exact integer quotient defining OEIS A081215.
    
    $$a(n)=\frac{n^{n+1}+(-1)^n}{(n+1)^2}.$$
    
    Let $r(n)$ be the least nonnegative remainder of $a(n)$ modulo $n^3-1$. Englander's conjecture gives the following six formulas.
    
    $$
    2r(n)=\begin{cases}
    n^3+n^2-n, & n\equiv 0\pmod 6,\\
    n^3-2n^2+2n-1, & n\equiv 1\pmod 6,\\
    n^3+3n^2-n-2, & n\equiv 2\pmod 6,\\
    n^3-2n^2+1, & n\equiv 3\pmod 6,\\
    n^3+n^2+n-2, & n\equiv 4\pmod 6,\\
    n^3-1, & n\equiv 5\pmod 6.
    \end{cases}
    $$

## Source or original work

    Mathew Englander, Comments on OEIS A081215, 19 October 2020. Conjecture XIV, PDF p. 63, both six-branch formulas. The definition of a(n) is on PDF p. 1.

## Definitions and assumptions

    The index $n$ is an integer with $n>2$. The quotient is exact, meaning $(n+1)^2a(n)=n^{n+1}+(-1)^n$. The least nonnegative remainder lies in $[0,n^3-1)$.
