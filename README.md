# Endpoint insertion into an ordinal sum

## Original statement

Suppose $x,y$ are incomparable and $Q=P-\{x,y\}=D\oplus U$ is an ordinal sum with $k=|D|$, $m=|U|$. Let $U$ be precisely the strict successors of $x$ and $D$ the strict predecessors of $y$. Then $e(P)=((k+1)(m+1)+1)e(Q)$, $e(P-x)=(m+1)e(Q)$, $e(P-y)=(k+1)e(Q)$ and $r(P)=(1+1/((k+1)(m+1)))(k+m+1)/(k+m+2)$.

## Source or original work

Vignali gives this result in the discussion of incomparable pairs. Swee Hong Chan and Igor Pak had posed the earlier general endpoint problem.

## Definitions and assumptions

Let $e(S)$ count linear extensions of a finite poset $S$, with $e(\varnothing)=1$. Let $n=|P|\ge 2$ and let $x,y$ be distinct, respectively minimal and maximal in $P$. All deletions are induced orders. Put $R(P;x,y)=e(P)e(P-x-y)/(e(P-x)e(P-y))$ and $r(P;x,y)=(n-1)R(P;x,y)/n$. Suppress $x,y$ when fixed.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section 6. Incomparable pairs

https://hexagonmath.org/pdf/2612.02502v1

Paper 6b2a88bdac4d0d5b30820ede / 6 / incomparable

SHA-256: 638fb331499158b08e8174f7781e6bcc50cba7c244c6ebbe5056516833af34fd

Section 6, page 5, insertion in an ordinal sum

Here is a family that attains this value. Letx∥y andQ =D⊕U (ordinal sum), with|D| =k,
|U| =m, where inP the elementx lies below exactly the elements ofU and y above exactly the
elements ofD. Insertingx andy into a linear extension ofQ givese(P ) = ((k +1)(m+1)+1) e(Q),
e(P−x ) = (m + 1)e(Q)and e(P−y ) = (k + 1)e(Q), whatever the internal orders ofD and U.
Hence n−1
n R=
(
1 + 1
(k+ 1)(m+ 1)
)k+m+ 1
k+m+ 2 .
