# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are singularities of the companion-matrix geodesic system Eliasson nondegenerate?

## Original statement

    For each positive integer $N$, take the canonical coordinates $(w,p)$ on $T^*\mathbb R^N$ with symplectic form $\omega=\sum_{i=1}^N dw_i\wedge dp_i$. Let $M(w)$ be the companion matrix with first column $(-w_1,\ldots,-w_N)^{\mathsf T}$, ones on the superdiagonal and all other entries zero. Let $G(w)$ be the contravariant metric whose entries are
    $$
    G_{ij}(w)=
    \begin{cases}
    0&i+j<N+1,\\
    1&i+j=N+1,\\
    w_{i+j-N-1}&i+j>N+1 .
    \end{cases}
    $$
    Use the coefficients $A_k$ of the adjugate polynomial
    $$
    \operatorname{adj}(\lambda\operatorname{Id}-M(w))
    =\sum_{k=0}^{N-1}\lambda^{N-1-k}A_k(w),
    \qquad
    A_k=M^k+\sum_{j=1}^k w_j M^{k-j}.
    $$
    Define $I_k(w,p)=\tfrac12 p^{\mathsf T} A_k(w)G(w)p$ and $F=(I_0,\ldots,I_{N-1})$. The Hamiltonian is $I_0$.
    
    Is every singular point of $F$ Eliasson nondegenerate, in every such dimension?

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev, Vladimir S. Matveev, Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry, arXiv version one, 2026. Section Three, page nineteen, Problem One, the question about Eliasson nondegeneracy.

## Definitions and assumptions

    The phase space is the entire real cotangent bundle and the Hamiltonian has zero potential. At a point $x$ of rank $r=\operatorname{rank}dF_x<N$, put $W=\operatorname{span}\{X_{I_k}(x):0\le k<N\}$. These Hamiltonian vectors span an isotropic subspace, and $W^\omega=\ker dF_x$. The quadratic forms of the combinations $L_a=\sum_{k=0}^{N-1}a_k I_k$ with $d(L_a)_x=0$, obtained from half their Hessians at $x$, descend to $W^\omega/W$.
    
    Nondegeneracy means that in some linear symplectic coordinates $(q,p)$ of this quotient, their span is the full span of a Williamson family. The family has $e$ elliptic blocks $q_j^2+p_j^2$, $h$ hyperbolic blocks $q_jp_j$, and $f$ focus blocks with pairs $q_jp_j+q_{j+1}p_{j+1}$ and $q_jp_{j+1}-q_{j+1}p_j$. The blocks use disjoint coordinates and $e+h+2f=N-r$.

## Source attribution

Authors: Alexey V. Bolsinov, Andrey Yu. Konyaev, Vladimir S. Matveev

Location: Section Three, page nineteen, Problem One, the question about Eliasson nondegeneracy.

Registration kind: `written-result`

Bolsinov, Konyaev and Matveev give the commuting integrals in Proposition Three point One and display the two-dimensional potential-free system in Section Four, subsection One. Its stationary zero-momentum plane supplies a counterexample to universal Eliasson nondegeneracy. The criterion takes its name from Eliasson.

Previous manuscript commit: `06adbc218a633670ca03014462438527c894238b`

## 中文题面

对每个正整数 $N$，在 $T^*\mathbb R^N$ 上取典范坐标 $(w,p)$，辛形式为 $\omega=\sum_{i=1}^N dw_i\wedge dp_i$。设 $M(w)$ 为伴随矩阵，第一列是 $(-w_1,\ldots,-w_N)^{\mathsf T}$，超对角线元素为一，其余元素为零。设 $G(w)$ 为逆变度量，其矩阵元素为
$$
G_{ij}(w)=
\begin{cases}
0&i+j<N+1,\\
1&i+j=N+1,\\
w_{i+j-N-1}&i+j>N+1 .
\end{cases}
$$
设 $A_k$ 为下列多项式的系数，其值由特征矩阵的代数余子式伴随矩阵给出：
$$
\operatorname{adj}(\lambda\operatorname{Id}-M(w))
=\sum_{k=0}^{N-1}\lambda^{N-1-k}A_k(w),
\qquad
A_k=M^k+\sum_{j=1}^k w_j M^{k-j}.
$$
定义 $I_k(w,p)=\tfrac12 p^{\mathsf T} A_k(w)G(w)p$ 以及 $F=(I_0,\ldots,I_{N-1})$。哈密顿量为 $I_0$。

在上述每个维数中，$F$ 的每一个奇异点是否都满足 Eliasson 非退化性？
