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
