# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Le Duy Phuc’s conjecture on the exact leading constant of OEIS A023433

## Original statement

    Let $a_n=[z^n]A(z)$ be the generalized Catalan numbers of OEIS A023433, with $A(z)$ the unique real formal power series satisfying
    
    $$
    z^3A(z)^2-(1-z+z^3+z^4)A(z)+1=0.
    $$
    
    Let $d$ be the unique real root greater than $2$ of
    
    $$
    d^5-2d^4+d^3-d^2-2d-1=0.
    $$
    
    Prove Le Duy Phuc’s conjecture that
    
    $$
    \lim_{n\to\infty}\frac{n^{3/2}\,a_n}{d^n}=\frac12\sqrt{\frac{d^4-2d^3+5d^2+d}{\pi}}>0.
    $$

## Source or original work

    Le Duy Phuc, The On-Line Encyclopedia of Integer Sequences (OEIS), A023433, 27 November 2026. OEIS A023433, revision 31, FORMULA, third entry, dated 27 November 2026. The preceding entry gives the asymptotic scale and its growth polynomial. The sequence heading and OFFSET give the generating equation and starting index.

## Definitions and assumptions

    Use real formal power series and the OEIS offset $0$. The limit is taken over $n\in\{0,1,2,\ldots\}$.
