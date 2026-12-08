# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bala’s supercongruence for the fractional factorial ratios of OEIS A347854

## Original statement

    For each nonnegative integer $n$, define the integer-valued sequence $a$ by
    $$a(n)=\frac{(6n)!}{(3n)!\,(2n)!}\,\frac{\Gamma(1+n/2)}{\Gamma(1+3n/2)}.$$
    Does the following supercongruence hold for every prime $p\ge 5$ and all positive integers $n$ and $k$?
    $$a(np^k)\equiv a(np^{k-1})\pmod{p^{3k}}.$$

## Source or original work

    Peter Bala, OEIS A347854, revision #3 of September 16, 2021. The sequence and conjecture appear in %N and %F of the full entry.

## Definitions and assumptions

    The factors $(6n)!$, $(3n)!$ and $(2n)!$ are ordinary factorials. The fractional factorial convention is $x!=\Gamma(1+x)$ for $x\ge 0$, with the real Gamma function. The two values compared are integers. The congruence means that $p^{3k}$ divides $a(np^k)-a(np^{k-1})$ in $\mathbb{Z}$.
