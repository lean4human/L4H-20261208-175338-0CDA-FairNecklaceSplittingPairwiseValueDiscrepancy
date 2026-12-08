# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pairwise value discrepancy in fair necklace splitting (Alon–Grabarz–Grytczuk–Więcławska, Question 6.1, second question)

## Original statement

    For every integer $t\geq 2$, does there exist a nonnegative real constant $c_t$ such that the following holds for every integer $k\geq 1$?
    
    Let $x_1,\ldots,x_n$ be the beads of a finite open necklace in their linear order. Each bead has one of $k$ colours and a nonnegative real value $v(x)$ under a common additive valuation. The number of beads of each colour is divisible by $t$.
    
    Can the beads be partitioned into $t$ labelled bundles $B_1,\ldots,B_t$ so that each colour occurs equally often in each bundle, there are at most $(t-1)(k+1)$ cuts, and
    $$|v(B_i)-v(B_j)|\leq c_t M\qquad\text{for all }i,j,$$
    where $v(B)=\sum_{x\in B}v(x)$ and $M$ is the maximum value of a bead on the entire necklace, with $M=0$ for the empty necklace? A cut is counted for each pair of consecutive beads assigned to different bundles.

## Source or original work

    Noga Alon, Zuzanna Grabarz, Jarosław Grytczuk, and Marta Więcławska, Fair splitting of necklaces with valued beads, arXiv:2612.09956v1, 6 December 2026. Section 6.2, Question 6.1, second question (p. 24).

## Definitions and assumptions

    $t\geq 2$ and $k\geq 1$ are integers. The necklace is finite and open, every colour count is divisible by $t$, and all recipients evaluate bundles by summing the same nonnegative bead values. The constant $c_t$ may depend on $t$ alone.
