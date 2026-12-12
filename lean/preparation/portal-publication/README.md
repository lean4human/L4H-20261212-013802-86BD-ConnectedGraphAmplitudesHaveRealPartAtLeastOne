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
