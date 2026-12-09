# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharp worst-case process fidelity of the marginal approximation to the effective noise (MATEN)

## Original statement

    For $N\ge 1$ qubits, let $A_N=\{0,1,2,3\}^N$ and write $P_a=\bigotimes_{k=0}^{N-1}\sigma_{a_k}$ for $a\in A_N$, where $(\sigma_0,\sigma_1,\sigma_2,\sigma_3)=(I,X,Y,Z)$ are the unnormalized Pauli matrices. Let $\chi$ be the process matrix of a completely positive trace-preserving (CPTP) map in this basis. Write $\chi_k$ for the partial trace of $\chi$ over all process coordinates except $k$. Its entries are $(\chi_k)_{ij}=\sum_{y\in A_N:\,y_k=i}\chi_{y,y[k\leftarrow j]}$, where $y[k\leftarrow j]$ replaces coordinate $k$ by $j$. The marginal approximation has process matrix $\chi_{\mathrm{MA}}=\bigotimes_{k=0}^{N-1}\chi_k$. Use the squared Uhlmann fidelity
    $$
    F(\rho,\sigma)=\left(\operatorname{Re}\operatorname{tr}\sqrt{\sqrt{\rho}\,\sigma\sqrt{\rho}}\right)^2.
    $$
    
    Does every such $\chi$ satisfy $F(\chi,\chi_{\mathrm{MA}})\ge 4^{-N}$, with minimum $4^{-N}$ for every $N\ge 2$?
    
    For the proposed attaining family, let $U_N$ act on the computational basis by sending $|y\rangle$ to $|y\circ r_N\rangle$, where $r_N(k)=(k+1)\bmod N$. Define
    $$
    \psi_N(a)=2^{-N}\operatorname{tr}(P_aU_N),\qquad \chi_N=\psi_N\psi_N^\dagger.
    $$
    For every $N\ge 2$, does $\sum_{a\in A_N}\psi_N(a)P_a=U_N$ hold, with $\chi_N$ a CPTP process matrix, every $\chi_{N,k}=I_4/4$, and $F(\chi_N,\bigotimes_k\chi_{N,k})=4^{-N}$?

## Source or original work

    James Sud, Jeffrey Marshall, Zhihui Wang, Eleanor Rieffel, and Filip A. Wudarski, Dual Map Framework for Noise Characterization of Quantum Computers, arXiv:2112.04414v1 (2021). Published in Physical Review A 106, 012606 (2022). Section IV, “Local vs Non-Local Channels,” pp. 5–6 (PDF pp. 5–6), from the conjecture immediately after Eq. (28) through the open-problem sentence and Eq. (29).

## Definitions and assumptions

    The process coordinates have dimension four. Complete positivity and trace preservation mean that $\chi$ is positive semidefinite and $\sum_{a,b\in A_N}\chi_{ab}P_bP_a=I_{2^N}$. The lower bound is for $N\ge 1$. The cyclic-shift assertions are for $N\ge 2$.
