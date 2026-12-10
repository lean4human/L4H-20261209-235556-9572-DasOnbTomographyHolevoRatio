# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Das et al.’s NHCRB-to-HCRB conjecture for full orthonormal qudit tomography

## Original statement

    For every integer $d\ge 2$, let $n=d^2-1$ and let $(B_j)_{j=1}^n$ be a Hilbert–Schmidt orthonormal basis of the real vector space of traceless Hermitian $d\times d$ complex matrices. For every $\theta\in\mathbb R^n$ for which the matrix
    $$
    \rho_\theta=\frac{I_d}{d}+\sum_{j=1}^n\theta_j B_j
    $$
    is positive semidefinite, prove that the identity-weight Nagaoka–Hayashi and Holevo Cramér–Rao bounds satisfy
    $$
    C_{\mathrm{NHCRB}}[\rho_\theta]\le (d+1)\,C_{\mathrm{HCRB}}[\rho_\theta].
    $$
    The basis is normalized by $\operatorname{tr}(B_j B_k)=\delta_{jk}$, so $\operatorname{tr}(\rho_\theta)=1$ follows from the model. The inequality gives the pointwise upper bound $d+1$ on the NHCRB-to-HCRB ratio.

## Source or original work

    Aritra Das, Lorcán O. Conlon, Jun Suzuki, Simon K. Yung, Ping K. Lam, and Syed M. Assad, “Holevo Cramér-Rao bound: How close can we get without entangling measurements?”, Quantum 9, 1867 (2025), DOI 10.22331/q-2025-09-30-1867. arXiv:2405.09622v2, 25 September 2025. arXiv:2405.09622v2, §3.2.1, p. 8, left column, paragraph immediately after Theorem 3. The proposed bound is the sentence beginning “Thus for the linear GMM model”. The source’s ratio definition in §3.1 uses full-rank models. This pointwise formulation also covers singular positive semidefinite states, as in the archived TrureTuring statement.

## Definitions and assumptions

    Use identity weight on the $n$ parameters. Every locally unbiased family $X=(X_j)_{j=1}^n$ consists of Hermitian matrices satisfying
    $$
    \operatorname{tr}(\rho_\theta X_k)=\theta_k,\qquad
    \operatorname{tr}(B_j X_k)=\delta_{jk}.
    $$
    For $Z_{jk}=\operatorname{tr}(\rho_\theta X_jX_k)$, take $\operatorname{Im}Z$ entrywise and use the trace norm $\lVert A\rVert_1=\operatorname{tr}\sqrt{A^\dagger A}$. The Holevo bound uses the infimum over those $X$.
    
    $$
    C_{\mathrm{HCRB}}[\rho_\theta]=\inf_X
    \left(\operatorname{Re}\operatorname{tr}(Z)+\lVert\operatorname{Im}Z\rVert_1\right)
    -\sum_{j=1}^n\theta_j^2.
    $$
    The Nagaoka–Hayashi bound uses the same $X$ and Hermitian blocks $L_{jk}=L_{kj}$. The $nd\times nd$ matrix with $(j,k)$ block $L_{jk}-X_jX_k$ must be positive semidefinite.
    
    $$
    C_{\mathrm{NHCRB}}[\rho_\theta]=\inf_{X,L}
    \operatorname{Re}\sum_{j=1}^n\operatorname{tr}(\rho_\theta L_{jj})-\sum_{j=1}^n\theta_j^2.
    $$

## Source attribution

Authors: Aritra Das, Lorcán O. Conlon, Jun Suzuki, Simon K. Yung, Ping K. Lam, Syed M. Assad

Location: arXiv:2405.09622v2, §3.2.1, p. 8, left column, paragraph immediately after Theorem 3. The proposed bound is the sentence beginning “Thus for the linear GMM model”.

Das et al. prove that the ratio equals d+1 at the maximally mixed state (Theorem 2) and give the universal upper bound d+2 for orthonormal tomography (Theorem 3). The cited TrureTuring Lean result proves the proposed pointwise d+1 bound for every dimension d ≥ 2, every full orthonormal traceless Hermitian basis and every positive semidefinite model state with identity weight.

Previous manuscript commit: `e58c950c19b227a2161c381403f1d4b51ab6d8b8`

## 中文题面

对每个整数 $d\ge 2$，令 $n=d^2-1$，取无迹 Hermitian 复 $d\times d$ 矩阵所成实向量空间的任意 Hilbert–Schmidt 正交归一基 $(B_j)_{j=1}^n$。对每个使
$$
\rho_\theta=\frac{I_d}{d}+\sum_{j=1}^n\theta_j B_j
$$
为半正定矩阵的 $\theta\in\mathbb R^n$，证明单位权重下的 Nagaoka–Hayashi 与 Holevo Cramér–Rao 界满足
$$
C_{\mathrm{NHCRB}}[\rho_\theta]\le (d+1)\,C_{\mathrm{HCRB}}[\rho_\theta].
$$
基的归一化为 $\operatorname{tr}(B_j B_k)=\delta_{jk}$，模型自动满足 $\operatorname{tr}(\rho_\theta)=1$。该不等式给出每个状态下 NHCRB 与 HCRB 比值的上界 $d+1$。
