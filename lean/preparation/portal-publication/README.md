# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Malkoun’s real-part lower bound for connected graph amplitudes

## Original statement

    For a configuration $x$ of a graph $G$, define $A_G(x)$ as follows. Let $S_G$ be the set of ordered pairs $(u,v)$ with $\{u,v\}\in E$. For $d=(u,v)\in S_G$, write $\bar d=(v,u)$ and set $(a_d,b_d,c_d)=(x(v)-x(u))/\lVert x(v)-x(u)\rVert$. Choose $\psi_d\in\mathbb C^2$ of norm one satisfying
    $$
    \begin{pmatrix}
    c_d & a_d-\mathrm{i}b_d\\
    a_d+\mathrm{i}b_d & -c_d
    \end{pmatrix}\psi_d=\psi_d.
    $$
    Let $P_G$ be the group of permutations of $S_G$ that preserve the first vertex of every pair. Choose a set $\Delta\subseteq S_G$ containing one direction for each edge. For column vectors $z,w\in\mathbb C^2$, put $\omega(z,w)=z_1w_2-z_2w_1$. The amplitude is
    $$
    A_G(x)=
    \frac{\displaystyle\sum_{\sigma\in P_G}
          \prod_{d\in\Delta}\omega(\psi_{\sigma(d)},\psi_{\sigma(\bar d)})}
         {\displaystyle\prod_{d\in\Delta}\omega(\psi_d,\psi_{\bar d})}.
    $$
    For each edge the opposite directions give orthogonal unit vectors, so the denominator is nonzero. The ratio is independent of the choices of spinor phases and edge directions.
    
    Is $\operatorname{Re} A_G(x)\ge 1$ for every connected finite undirected simple graph $G$ and every $x\in C_G(\mathbb R^3)$?

## Source or original work

    Joseph Malkoun, Finite graphs and configurations of points, third arXiv version, 2026. Section Six, page 16, the conjecture following the numerical tests.

## Definitions and assumptions

    Let $G=(V,E)$ be any connected finite undirected simple graph. A configuration $x\in C_G(\mathbb R^3)$ is a map $x\colon V\to\mathbb R^3$ such that $x(u)\ne x(v)$ for every $\{u,v\}\in E$. Nonadjacent vertices may coincide.

## Source attribution

Authors: Joseph Malkoun

Location: Section Six, page 16, the conjecture following the numerical tests. The configuration space and amplitude are defined in Section Two, pages 3 through 5.

Joseph Malkoun proposed the connected graph inequality. His Proposition Four point Three proves the bound for stars, and his Theorem Four point Four proves it for paths on two through five vertices.

Previous manuscript commit: `d4cf6ea7bc3bb883af1b8212159cfe9128c4049c`

## 中文题面

对图 $G$ 的构型 $x$，如下定义 $A_G(x)$。令 $S_G$ 为所有满足 $\{u,v\}\in E$ 的有序对 $(u,v)$ 的集合。对于 $d=(u,v)\in S_G$，记 $\bar d=(v,u)$，并令 $(a_d,b_d,c_d)=(x(v)-x(u))/\lVert x(v)-x(u)\rVert$。选取单位向量 $\psi_d\in\mathbb C^2$，使其满足
$$
\begin{pmatrix}
c_d & a_d-\mathrm{i}b_d\\
a_d+\mathrm{i}b_d & -c_d
\end{pmatrix}\psi_d=\psi_d.
$$
令 $P_G$ 为 $S_G$ 上保持每个有序对起点的置换群。选取集合 $\Delta\subseteq S_G$，使每条边恰有一个方向在其中。对列向量 $z,w\in\mathbb C^2$，令 $\omega(z,w)=z_1w_2-z_2w_1$。图振幅为
$$
A_G(x)=
\frac{\displaystyle\sum_{\sigma\in P_G}
      \prod_{d\in\Delta}\omega(\psi_{\sigma(d)},\psi_{\sigma(\bar d)})}
     {\displaystyle\prod_{d\in\Delta}\omega(\psi_d,\psi_{\bar d})}.
$$
同一条边的两个方向给出相互正交的单位向量，因此分母非零。该比值与旋量相位和边方向的选取无关。

对每个连通有限无向简单图 $G$ 和每个 $x\in C_G(\mathbb R^3)$，是否都有 $\operatorname{Re} A_G(x)\ge 1$？
