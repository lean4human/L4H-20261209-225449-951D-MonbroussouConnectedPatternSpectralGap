# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Monbroussou et al.’s Conjecture F1 on spectral gaps of connected RBS/FBS patterns at fixed Hamming weight

## Original statement

    Fix a positive Hamming weight $k$ independently of $n$. For each $n\ge 2$, let $p_n$ be a connected ordered RBS/FBS gate pattern on $n$ qubits of length $J_n$. Assume that $J_n\le c n^a$ for all $n\ge 2$ for some $c,a\in\mathbb N$.
    
    For $n>k$, index the weight-$k$ computational basis by the $k$-element subsets $X_{n,k}$ of $\{1,\ldots,n\}$. A gate on qubits $i,j$ induces a permutation matrix $S_{ij}$ on this basis by exchanging $i$ and $j$ in each subset. Its stochastic matrix is $P_{ij}=(I+S_{ij})/2$, the entrywise square of the RBS/FBS gate matrix at angle $\pi/4$. If $P_{n,j}$ is the matrix of the $j$th gate, set $T_n=P_{n,J_n}\cdots P_{n,1}$ so that the first listed gate acts first.
    
    Show that there exist $d>0$ and $b\in\mathbb N$ such that for every $n\ge 2$ with $k<n$ the spectral gap satisfies
    $$
    \Delta_n=1-|\lambda_2(T_n)|\ge \frac{d}{n^b},
    $$
    where $|\lambda_2(T_n)|$ is the second-largest eigenvalue modulus counted with algebraic multiplicity. Equivalently, for every such $n$, every $\mu\in\mathbb C$ and every nonzero $v\in\mathbb C^{X_{n,k}}$ with $\sum_{A\in X_{n,k}}v_A=0$ and $T_n v=\mu v$ satisfy $|\mu|\le 1-d/n^b$. The constants are uniform in $n$ for the fixed weight and pattern family.

## Source or original work

    Léo Monbroussou, Eliott Z. Mamon, Jonas Landman, Alex B. Grilo, Romain Kukla, and Elham Kashefi, Trainability and Expressivity of Hamming-Weight Preserving Quantum Circuits for Machine Learning, Quantum 9, 1745 (2025). arXiv:2309.15547v4. DOI 10.22331/q-2025-05-15-1745. Appendix F.7, Conjecture F1 and Eq. (F.76), PDF and printed p. 42. Eq. (F.8) on p. 32 and Eq. (F.14) on p. 33 define the matrices. Definition F1 on p. 36 defines connected patterns.

## Definitions and assumptions

    Fix $k\in\mathbb N$ with $k\ge 1$. For each $n\ge 2$, the ordered pattern $p_n$ contains $J_n$ RBS (reconfigurable beam splitter) or FBS (fermionic beam splitter) gates, each on two distinct qubits. Form a graph on all $n$ qubits by joining the two qubits of each gate. This graph is connected for every $n\ge 2$. Assume that there are $c,a\in\mathbb N$ with $J_n\le c n^a$ for every $n\ge 2$.

## Source attribution

Authors: Léo Monbroussou, Eliott Z. Mamon, Jonas Landman, Alex B. Grilo, Romain Kukla, Elham Kashefi

Location: Appendix F.7, Conjecture F1 and Eq. (F.76), PDF and printed p. 42. Eq. (F.8) on p. 32 and Eq. (F.14) on p. 33 define the matrices. Definition F1 on p. 36 defines connected patterns.

Monbroussou, Mamon, Landman, Grilo, Kukla and Kashefi pose Conjecture F1 and present numerical evidence in Appendix F.9. TrureTuring contributors prove the uniform inverse-polynomial bound for the stated connected families at each fixed positive weight in the cited Lean declaration.

Previous manuscript commit: `6b6aa8a1f6f548f75f9d1c8a95b0568d71c258c1`

## 中文题面

固定正汉明重量 $k$，使其独立于 $n$。对每个 $n\ge 2$，令 $p_n$ 为 $n$ 个量子比特上的连通有序 RBS/FBS 门模式，长度为 $J_n$。假设存在 $c,a\in\mathbb N$，使得对所有 $n\ge 2$ 都有 $J_n\le c n^a$。

对 $n>k$，用 $\{1,\ldots,n\}$ 的所有 $k$ 元子集 $X_{n,k}$ 标记重量 $k$ 的计算基。作用于量子比特 $i,j$ 的门通过交换每个子集中的标签 $i,j$，在这组基上诱导置换矩阵 $S_{ij}$。该门的随机矩阵为 $P_{ij}=(I+S_{ij})/2$，即将角度为 $\pi/4$ 的 RBS/FBS 门矩阵逐项平方。记第 $j$ 个门的矩阵为 $P_{n,j}$，令 $T_n=P_{n,J_n}\cdots P_{n,1}$，使列表中的第一个门最先作用。

证明存在 $d>0$ 和 $b\in\mathbb N$，使得对每个满足 $n\ge 2$ 且 $k<n$ 的 $n$，谱隙满足
$$
\Delta_n=1-|\lambda_2(T_n)|\ge \frac{d}{n^b},
$$
其中 $|\lambda_2(T_n)|$ 是按代数重数计的第二大特征值模。等价地，对每个这样的 $n$，所有 $\mu\in\mathbb C$ 与满足 $\sum_{A\in X_{n,k}}v_A=0$ 和 $T_n v=\mu v$ 的非零向量 $v\in\mathbb C^{X_{n,k}}$ 都满足 $|\mu|\le 1-d/n^b$。对于固定的重量与门模式族，这两个常数统一适用于所有上述 $n$。

## Mathematical value

The spectral gap controls the convergence of the stochastic matrix powers used in the paper’s gradient variance estimates. At fixed Hamming weight in Theorem F4, the repetition scale is the product of the qubit count and the dimension of the fixed weight sector, divided by the spectral gap. An inverse polynomial lower bound on the gap makes this scale at most polynomial in the qubit count.

## 中文价值说明

谱隙控制论文估计梯度方差时所用的随机矩阵幂的收敛速度。定理 F4 在固定汉明重量下采用的重复次数尺度，是量子比特数与固定重量扇区维数的乘积除以谱隙。谱隙具有逆多项式下界时，这一尺度至多随量子比特数按多项式增长。
