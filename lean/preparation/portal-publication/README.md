# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Williams’s Question on Two-Step Walks on Discrete Tori

## Original statement

    Fix an integer $m\ge 2$. For every even integer $n\ge 4$, let $T_n^m$ be the discrete torus with vertex set $(\mathbb Z/n\mathbb Z)^m$. Two vertices are adjacent when they agree in all but one coordinate and differ by $+1$ or $-1$ modulo $n$ in that coordinate. Each vertex has $2m$ distinct neighbours.
    
    A balanced red-blue colouring is a partition of the vertices into sets $R$ and $B$ of equal size. For $C\in\{R,B\}$, start at a vertex chosen uniformly from $C$. At each of two steps, choose uniformly among the neighbours of the current vertex. Let $P_2(C)$ be the probability that both steps land in $C$. Returning to the starting vertex is allowed. The ordered pair is $(P_2(R),P_2(B))$.
    
    Let $\mathcal T^m$ be the family of tori with the indicated side lengths. Define $\mathcal P(\mathcal T^m)\subseteq\mathbb R^2$ by putting $(x,y)$ in it exactly when, for every $\varepsilon>0$, some such $n$ and some balanced colouring of $T_n^m$ satisfy
    $$
    |P_2(R)-x|<\varepsilon,\qquad |P_2(B)-y|<\varepsilon.
    $$
    
    The grid $\mathbb Z^m$ has an edge between two vertices when they agree in all but one coordinate and differ by $1$ in absolute value in that coordinate. A subset $S\subseteq\mathbb Z^m$ is an independent exact $r$-cover if no two vertices of $S$ are adjacent and every vertex outside $S$ has exactly $r$ neighbours in $S$. Let $A_m$ consist of all integers $0\le r\le 2m$ for which such a subset exists, and put $t_{m,r}=1-r/(2m)$. The symmetric convex hull $\operatorname{SymConv}(E)$ of $E\subseteq\mathbb R^2$ is the real convex hull of $E$ together with all points obtained from $E$ by interchanging the coordinates.
    
    Is it true that for every integer $m\ge 2$,
    $$
    \mathcal P(\mathcal T^m)=
    \operatorname{SymConv}\{(t_{m,r},t_{m,r}^{\,2})\mid r\in A_m\}?
    $$

## Source or original work

    Kada Williams, On Two Questions of Gray and Johnson, arXiv 2612.19418v1, Section 5, Question 6, page 10. The grid and walk definitions are in Sections 1, 2 and 4.

## Definitions and assumptions

    An odd side length gives an odd number of vertices, which precludes a balanced colouring. Side length two identifies the positive and negative moves in each coordinate. The even sides at least four implement the balanced torus convention with $2m$ distinct neighbours. The approximation criterion is equivalent to requiring the approximations at arbitrarily large even side lengths. Repeating a colouring along the quotient map from any positive multiple of its side length preserves the colour balance and both walk probabilities.
