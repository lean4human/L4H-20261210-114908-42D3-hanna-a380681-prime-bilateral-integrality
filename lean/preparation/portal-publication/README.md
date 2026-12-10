# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s Prime Bilateral Integrality Conjecture (OEIS A380681)

## Original statement

    Let $p\ge 2$ be an integer and let $F(x)\in\mathbb{Q}[[x]]$ satisfy $F(0)=1$ and
    
    $$px=\sum_{n\in\mathbb{Z}}(-1)^n x^{pn}\bigl(F(x)+x^n\bigr)^{pn}.$$
    
    Prove that $F(x)$ has integer coefficients if and only if $p$ is prime.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, OEIS A380681. A380681, COMMENTS, the paragraph beginning “Conjecture: if F(x) satisfies p*x”. The AUTHOR field credits Paul D. Hanna and dates the entry 30 January 2025.

## Definitions and assumptions

    Take integer powers in the formal Laurent series field $\mathbb{Q}((x))$. The bilateral equation is read coefficientwise. For every $N\ge 0$ and every integer $K\ge N+1$, require
    
    $$\sum_{n=-K}^{K}[x^N]\!\left((-1)^n x^{pn}\bigl(F(x)+x^n\bigr)^{pn}\right)=\begin{cases}p & N=1,\\0 & N\ne 1.\end{cases}$$
    
    The OEIS text says “some fixed integer $p$.” This formalization uses the range $p\ge 2$ specified in TrureTuring’s preregistration archive.
