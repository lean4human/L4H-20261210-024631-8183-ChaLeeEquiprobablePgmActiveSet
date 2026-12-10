# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cha–Lee conjecture on the pretty good measurement bound for equiprobable states

## Original statement

    For every pair of integers $d,N\ge 1$ and every ensemble of $N$ density matrices on $\mathbb C^d$ with equal priors, there exists a minimum-error optimal POVM $E$ whose nonzero effects have label set $A(E)=\{i\in[N]\mid E_i\ne 0\}$ satisfying
    
    $$
    (|A(E)|-1)\left(P_{A(E)}-\frac1N\right)
    \le (N-1)\left(P_{[N]}-\frac1N\right).
    $$

## Source or original work

    Hyunho Cha and Jungwoo Lee, Structural perspectives from quantum states and measurements in optimal state discrimination, arXiv:2507.05778v2 (24 August 2026). Quantum Information Processing 25, 310 (2026), DOI 10.1007/s11128-026-05335-6.

## Definitions and assumptions

    Write $[N]=\{1,\ldots,N\}$, let each $\sigma_i$ be positive semidefinite with trace $1$, and put $\widetilde\sigma_i=\sigma_i/N$. A POVM $E=(E_i)_{i\in[N]}$ has positive semidefinite effects with $\sum_i E_i=I$. It is optimal if it maximizes $\sum_i\operatorname{Re}\operatorname{tr}(\widetilde\sigma_iE_i)$ over all such POVMs.
    
    For a label set $B\subseteq[N]$, define the pretty good measurement (PGM) score at the original priors by
    
    $$
    S_B=\sum_{j\in B}\widetilde\sigma_j,\qquad
    P_B=\sum_{i\in B}\operatorname{Re}\operatorname{tr}
    \bigl(\widetilde\sigma_i S_B^{-1/2}\widetilde\sigma_i S_B^{-1/2}\bigr).
    $$
    
    The operator $S_B^{-1/2}$ acts by $\lambda^{-1/2}$ on the eigenspace of each $\lambda>0$ and by zero on the kernel. Thus $P_{[N]}$ is the full-ensemble PGM score and $P_{A(E)}$ is the active-set score with each prior still equal to $1/N$.
