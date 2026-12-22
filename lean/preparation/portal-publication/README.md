# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Endpoint insertion into an ordinal sum

## Original statement

    Suppose $x,y$ are incomparable and $Q=P-\{x,y\}=D\oplus U$ is an ordinal sum with $k=|D|$, $m=|U|$. Let $U$ be precisely the strict successors of $x$ and $D$ the strict predecessors of $y$. Then $e(P)=((k+1)(m+1)+1)e(Q)$, $e(P-x)=(m+1)e(Q)$, $e(P-y)=(k+1)e(Q)$ and $r(P)=(1+1/((k+1)(m+1)))(k+m+1)/(k+m+2)$.

## Source or original work

    Vignali gives this result in the discussion of incomparable pairs. Swee Hong Chan and Igor Pak had posed the earlier general endpoint problem.

## Definitions and assumptions

    Let $e(S)$ count linear extensions of a finite poset $S$, with $e(\varnothing)=1$. Let $n=|P|\ge 2$ and let $x,y$ be distinct, respectively minimal and maximal in $P$. All deletions are induced orders. Put $R(P;x,y)=e(P)e(P-x-y)/(e(P-x)e(P-y))$ and $r(P;x,y)=(n-1)R(P;x,y)/n$. Suppress $x,y$ when fixed.
