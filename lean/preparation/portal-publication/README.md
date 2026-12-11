# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Freewan–Hayajneh Conjecture 3 on powers of weighted geometric means

## Original statement

    Let $n,m$ be positive integers. Let $P_n$ be the set of positive definite matrices in $M_n(\mathbb C)$. For every two families $A_i,B_i\in P_n$ indexed by $1\le i\le m$, every real $t\in[0,1]$, every real $p>0$, $r>0$ and $s>0$ with $sr\ge1$, and every unitarily invariant norm $N$ on $M_n(\mathbb C)$, does the following inequality hold?
    
    $$
    N\!\left(\sum_{i=1}^m (A_i^s\mathbin{\#_t}B_i^s)^r\right)
    \le
    N\!\left(
      \left[
        S_A^{(1-t)srp/2} S_B^{tsrp} S_A^{(1-t)srp/2}
      \right]^{1/p}
    \right),
    \qquad S_A=\sum_{i=1}^m A_i,\quad S_B=\sum_{i=1}^m B_i.
    $$

## Source or original work

    Shaima’a Freewan and Mostafa Hayajneh, “On a conjecture related to the geometric mean and norm inequalities,” Mathematical Inequalities & Applications 27, no. 1 (2024), pp. 193–200. DOI 10.7153/mia-2024-27-15. The authors propose Conjecture 3 in Section 1 on printed page 195.

## Definitions and assumptions

    A matrix $X\in M_n(\mathbb C)$ is positive definite if it is Hermitian and $v^*Xv>0$ for every nonzero $v\in\mathbb C^n$. Real powers of positive definite matrices act by the corresponding scalar powers on the eigenvalues. For $X,Y\in P_n$ and $t\in[0,1]$, the weighted geometric mean is given by
    
    $$
    X\mathbin{\#_t}Y
    = X^{1/2}\bigl(X^{-1/2}YX^{-1/2}\bigr)^t X^{1/2}.
    $$
    
    The norm $N$ satisfies the usual complex norm axioms and $N(UXV)=N(X)$ for all unitary $U,V\in M_n(\mathbb C)$ and every $X\in M_n(\mathbb C)$.
