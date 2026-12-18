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

## Source attribution

Authors: Kada Williams

Location: On Two Questions of Gray and Johnson, Section 5, Question 6, page 10

Williams proposed Question 6 and Theorem 5 already excludes an independent exact three-cover in dimension four. Gray and Johnson proved the covering-based inclusion. Trureturing formalized the obstruction and the balanced coloring and separation that disprove the equality. Williams 提出第六问，并在定理五中已排除四维独立恰三覆盖。Gray 与 Johnson 证明覆盖生成的包含关系。Trureturing 将此限制与四维平衡染色及分离论证一同形式化，否证了等式。

Previous manuscript commit: `0474ef5422604b728b556fa6934fb12ee6fdadf8`

## 中文题名

威廉斯关于离散环面两步随机游走的问题

## 中文题面

固定整数 $m\ge 2$。对每个偶整数 $n\ge 4$，令 $T_n^m$ 为顶点集 $(\mathbb Z/n\mathbb Z)^m$ 上的离散环面。两个顶点相邻，当且仅当它们只有一个坐标不同，且该坐标的差模 $n$ 等于 $+1$ 或 $-1$。每个顶点有 $2m$ 个不同的邻点。

平衡红蓝染色是把顶点划分为等大的红色集合 $R$ 和蓝色集合 $B$。对 $C\in\{R,B\}$，从 $C$ 中均匀选取起点，随后走两步，每一步都从当前顶点的邻点中均匀选取下一点。记两步到达的顶点都在 $C$ 中的概率为 $P_2(C)$。允许回到起点。按先红后蓝的次序记录概率对 $(P_2(R),P_2(B))$。

令 $\mathcal T^m$ 为上述边长的环面族。定义 $\mathcal P(\mathcal T^m)\subseteq\mathbb R^2$ 如下。点 $(x,y)$ 属于该集合，当且仅当对每个 $\varepsilon>0$，都存在一个上述边长 $n$ 和 $T_n^m$ 的一种平衡染色，使得
$$
|P_2(R)-x|<\varepsilon,\qquad |P_2(B)-y|<\varepsilon.
$$

在整数网格 $\mathbb Z^m$ 中，两个顶点相邻，当且仅当它们只有一个坐标不同，且该坐标差的绝对值为 $1$。如果 $S\subseteq\mathbb Z^m$ 内任意两个顶点都不相邻，且 $S$ 外每个顶点恰有 $r$ 个邻点在 $S$ 内，就称 $S$ 为独立恰 $r$-覆盖。令 $A_m$ 包含所有使这类集合存在的整数 $0\le r\le 2m$，并令 $t_{m,r}=1-r/(2m)$。对 $E\subseteq\mathbb R^2$，其对称凸包 $\operatorname{SymConv}(E)$ 是把 $E$ 及其中各点交换两个坐标所得的点一并取实凸包。

是否对每个整数 $m\ge 2$ 都有
$$
\mathcal P(\mathcal T^m)=
\operatorname{SymConv}\{(t_{m,r},t_{m,r}^{\,2})\mid r\in A_m\}?
$$

## 中文假设

奇数边长给出奇数个顶点，因而无法平分成两种颜色。边长为二时，同一坐标的正向与负向移动会到达同一顶点。取不小于四的偶数边长，使平衡染色的环面在每个顶点都有 $2m$ 个不同的邻点。逐坐标逼近的定义等价于要求可在任意大的偶数边长上逼近。沿商映射把染色重复到边长的任意正整数倍，颜色仍然平衡，两项游走概率也保持原值。

## 中文来源说明

Kada Williams，《关于 Gray 和 Johnson 的两个问题》，arXiv 2612.19418v1，第 5 节第 6 问，第 10 页。网格和游走的定义见第 1、2、4 节。
