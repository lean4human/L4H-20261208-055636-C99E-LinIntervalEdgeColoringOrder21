# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lin's odd-order interval edge-coloring equality at order 21

## Original statement

    For an integer $n\ge 2$, let $M(n)$ be the maximum, among all finite simple graphs on exactly $n$ vertices with at least one edge, of the span $w$ attained by an interval edge-coloring. Define the Takagi function and Lin's upper bound by
    
    $$T(x)=\sum_{j=0}^{\infty}2^{-j}\operatorname{dist}(2^j x,\mathbb Z),\qquad D(n)=\lceil nT(1/n)\rceil,\qquad W^*(n)=2n-2-D(n).$$
    
    Here $\operatorname{dist}(y,\mathbb Z)=\min_{k\in\mathbb Z}|y-k|$. Lemma 3.6 gives $D(21)=5$, so $W^*(21)=35$. Lin asks which odd orders attain this bound. At order 21, does the equality
    
    $$M(21)=W^*(21)=35$$
    
    hold? Prove or disprove this equality.

## Source or original work

    Yu-Chia Lin, The Takagi Function and the Maximum Span of Interval Edge-Colorings, arXiv:2612.05310v1 (3 Dec 2026). DOI: 10.48550/arXiv.2612.05310. §11, Concluding perspective, printed p. 31, “Characterizing which odd orders satisfy M(n) = W*(n) (beginning at n = 15)”; here n = 21. The definitions are in §1 (printed pp. 2–3), the bounds in Theorems 1.1–1.2 (p. 3), and the ceiling evaluation in Lemma 3.6 (pp. 9–10). The paper proves 34 ≤ M(21) ≤ 35. The exact result M(21) = 34 is due to TrureTuring’s pinned theorem IntervalOrder21.exactOptimum21 at 6a75e45ffa17e072af804ba14016546336421869.

## Definitions and assumptions

    - A graph $G$ has exactly $|V(G)|=21$ vertices, is undirected and simple (no loops or parallel edges), and has at least one edge. Isolated vertices and disconnected graphs are allowed.
    - An interval $w$-coloring has positive integer span $w\ge 1$. Its edge-coloring map is $c:E(G)\to\{1,\ldots,w\}$, is surjective on this entire palette, and assigns different colors to distinct edges sharing a vertex.
    - For each nonisolated vertex $v$, its incident color set is exactly $\{a_v,a_v+1,\ldots,b_v\}$ for some integers $1\le a_v\le b_v\le w$. At an isolated vertex the incident color set is empty.
    - $M(21)$ is the greatest attainable span over all such graphs and colorings. Equivalently, the frozen proposition asserts that 35 belongs to the attainable positive spans and bounds each of them above.
