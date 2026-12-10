# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Spitzer and Nechita’s exact component count for diagonal-orthogonal quantum graphs with diagonal B

## Original statement

    Determine the exact number of connected components of $X_{A,\cdot,C}$ by proving the following formula for every $n,A,C,d$ satisfying the assumptions. Let $c$ count the connected components of the strange graph $\mathfrak{G}(A,C)$, whose distinct vertices $i,j$ are adjacent when the block on $(i,j),(j,i)$ is nonzero. Let $s_0$ count the components of this graph that consist of exactly two vertices $i,j$ joined by a strange edge, characterized by $A_{ij}=1/2$, with $d_i=d_j=0$. Then the number of quantum connected components is
    $$
    c+s_0.
    $$
    Here the quantum count is the largest $k$ for which there are $k$ nonzero orthogonal projections $P_1,\dots,P_k$ on $\mathbb{C}^n$ with $\sum_s P_s=I$ and
    $$
    P_s G(P_tZ)=0 \qquad (s\ne t,\ Z\in M_n(\mathbb{C})).
    $$
    The formula includes attainment of $k=c+s_0$ and an upper bound on every such $k$. A two-vertex strange component with two loopless vertices contributes one extra quantum component at every phase.

## Source or original work

    Gian Luca Spitzer and Ion Nechita, Quantum Graph Theory by Example, arXiv:2603.23651v3 (2 October 2026), Quantum 10, 2228 (2026), DOI 10.22331/q-2026-10-06-2228. §5 (Conclusion), p. 58, paragraph beginning “Another direction concerns the connectedness equivalence,” the exact count for the family with diagonal B and the role of isolated strange edges of phase π (content/conclusion.tex, line 8).

## Definitions and assumptions

    Let $n$ be a natural number, $A,C\in M_n(\mathbb{C})$, and $d\in\mathbb{C}^n$ with $A_{ii}=C_{ii}=d_i$ for every $i$. Put $B=\operatorname{Diag}(d)$. On the coordinates indexed by ordered pairs, define the realigned matrix $R$ as the direct sum of $B$ on the diagonal coordinates $(i,i)$ and the blocks
    $$
    R_{\{(i,j),(j,i)\}}=
    \begin{pmatrix} A_{ij} & C_{ij}\\ C_{ji} & A_{ji} \end{pmatrix}
    \qquad (i<j).
    $$
    Assume $R^\ast=R$, $R^2=R$, and $(A-B)^\ast=A-B$. These are the projector and undirectedness conditions for the family $X_{A,\cdot,C}=X_{A,B,C}$ with diagonal $B$. The adjacency operator $G=X_{A,\cdot,C}$ has entries
    $$
    G(Z)_{ik}=\sum_{a,b=1}^n Z_{ab}R_{(i,a),(k,b)}.
    $$
