# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erew–Goldstein Conjecture 1 on the stabilizer nature of SIC fiducials

## Original statement

    For every prime $d$, let $\psi\in\mathbb{C}^d$ be a normalized pure state that is a Weyl–Heisenberg symmetric informationally complete POVM (SIC-POVM) fiducial. Is $\psi$ necessarily a Clifford-stabilizer state in the sense of Erew and Goldstein? More precisely, must there exist a finite subgroup $G\subseteq\mathcal C'_{1,d}$ of the eigenphase-extended Clifford group such that its common fixed space is exactly the line of $\psi$,
    $$\{v\in\mathbb C^d:Uv=v\ \text{for every }U\in G\}=\mathbb C\psi?$$

## Source or original work

    Muhammad Erew and Moshe Goldstein, Extremizing Measures of Magic on Pure States by Clifford-stabilizer States, arXiv:2512.19657v2 (26 February 2026). §4.5.3, Conjecture 1 (Stabilizer nature of SIC fiducials), p. 69; reiterated in §9, p. 80.

## Definitions and assumptions

    Use the computational basis $(|j\rangle)_{j\in\mathbb Z/d\mathbb Z}$ of a single qudit. Put $\omega=e^{2\pi i/d}$, $\zeta=e^{\pi i/d}$, $X|j\rangle=|j+1\rangle$ and $Z|j\rangle=\omega^j|j\rangle$. The Pauli group is
    $$\mathcal P_{1,d}=\{(-1)^x\zeta^k X^aZ^b:x\in\mathbb Z/2\mathbb Z,\ a,b,k\in\mathbb Z/d\mathbb Z\}.$$
    Define $\mathcal C_{1,d}=\{U\in U(d):U\mathcal P_{1,d}U^\dagger=\mathcal P_{1,d}\}$ and $\widetilde{\mathcal C}_{1,d}=\mathcal C_{1,d}\cap SU(d)$. If $\Lambda$ is the set of all eigenvalues of all matrices in $\widetilde{\mathcal C}_{1,d}$, set $\mathcal C'_{1,d}=\{\lambda U:U\in\widetilde{\mathcal C}_{1,d},\ \lambda\in\Lambda\}$. The fiducial hypothesis is $\langle\psi,\psi\rangle=1$ and
    $$\big|\langle\psi,X^a Z^b\psi\rangle\big|=\frac1{\sqrt{d+1}}\quad\text{for every }(a,b)\ne(0,0)\text{ in }(\mathbb Z/d\mathbb Z)^2.$$
    The displacement operators in Definition 14 differ from the displayed Weyl words by scalar phases of modulus one, which leave the absolute overlaps unchanged.
