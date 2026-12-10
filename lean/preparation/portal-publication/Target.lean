import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder
open Matrix

/-- The trace norm is the real trace of the positive square root of Aᴴ A. -/
noncomputable def DasOnbTomography.traceNorm {m n R : Type*}
    [Fintype m] [Fintype n] [RCLike R] (A : Matrix m n R) : ℝ :=
  open Classical in
  RCLike.re (CFC.sqrt (Aᴴ * A)).trace

/-- Hilbert–Schmidt orthonormal traceless Hermitian matrices, with source normalization. -/
def DasOnbTomography.IsTracelessONB (d : ℕ)
    (b : Fin (d ^ 2 - 1) → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ j, (b j).IsHermitian) ∧ (∀ j, (b j).trace = 0) ∧
  ∀ j k, (b j * b k).trace = if j = k then 1 else 0

/-- The full linear tomography model. The target assumes a positive semidefinite state. -/
noncomputable def DasOnbTomography.model (d : ℕ) (b : Fin (d ^ 2 - 1) → Matrix (Fin d) (Fin d) ℂ)
    (θ : Fin (d ^ 2 - 1) → ℝ) : Matrix (Fin d) (Fin d) ℂ :=
  (1 / (d : ℂ)) • 1 + ∑ j, (θ j : ℂ) • b j

/-- The source's uncentered locally unbiased operators. -/
def DasOnbTomography.IsLUB (d : ℕ) (b : Fin (d ^ 2 - 1) → Matrix (Fin d) (Fin d) ℂ)
    (θ : Fin (d ^ 2 - 1) → ℝ)
    (x : Fin (d ^ 2 - 1) → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ k, (x k).IsHermitian) ∧ (∀ k, (DasOnbTomography.model d b θ * x k).trace = (θ k : ℂ)) ∧
  ∀ j k, (b j * x k).trace = if j = k then 1 else 0

/-- The complex covariance matrix before subtracting the parameter square. -/
noncomputable def DasOnbTomography.zMatrix {d n : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ)
    (x : Fin n → Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  fun j k => (ρ * x j * x k).trace

/-- Entrywise imaginary part, embedded into the complex matrices for the trace norm. -/
noncomputable def DasOnbTomography.imPart {n : ℕ}
    (a : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  fun j k => ((a j k).im : ℂ)

/-- Symmetric Hermitian blocks and the source's semidefinite constraint.
The block matrix is indexed by pairs consisting of a parameter and a quantum index. -/
def DasOnbTomography.IsAdmissible {d n : ℕ} (x : Fin n → Matrix (Fin d) (Fin d) ℂ)
    (l : Fin n → Fin n → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ j k, (l j k).IsHermitian) ∧ (∀ j k, l j k = l k j) ∧
  (show Matrix (Fin n × Fin d) (Fin n × Fin d) ℂ from
    fun a b => (l a.1 b.1 - x a.1 * x b.1) a.2 b.2).PosSemidef

/-- Holevo Cramér–Rao bound with identity weight, as the source infimum. -/
noncomputable def DasOnbTomography.hcrb (d : ℕ) (b : Fin (d ^ 2 - 1) → Matrix (Fin d) (Fin d) ℂ)
    (θ : Fin (d ^ 2 - 1) → ℝ) : ℝ :=
  sInf {c : ℝ | ∃ x, DasOnbTomography.IsLUB d b θ x ∧
    c = (DasOnbTomography.zMatrix (DasOnbTomography.model d b θ) x).trace.re +
      DasOnbTomography.traceNorm
        (DasOnbTomography.imPart (DasOnbTomography.zMatrix (DasOnbTomography.model d b θ) x))} -
    ∑ j, θ j ^ 2

/-- Nagaoka–Hayashi Cramér–Rao bound with identity weight, as the source infimum. -/
noncomputable def DasOnbTomography.nhcrb (d : ℕ) (b : Fin (d ^ 2 - 1) → Matrix (Fin d) (Fin d) ℂ)
    (θ : Fin (d ^ 2 - 1) → ℝ) : ℝ :=
  sInf {c : ℝ | ∃ x l, DasOnbTomography.IsLUB d b θ x ∧ DasOnbTomography.IsAdmissible x l ∧
    c = (∑ j, (DasOnbTomography.model d b θ * l j j).trace).re} - ∑ j, θ j ^ 2

/-- The full-ONB form of the conjecture of Das et al., arXiv:2405.09622v2. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d →
    ∀ b : Fin (d ^ 2 - 1) → Matrix (Fin d) (Fin d) ℂ,
    DasOnbTomography.IsTracelessONB d b →
    ∀ θ : Fin (d ^ 2 - 1) → ℝ, (DasOnbTomography.model d b θ).PosSemidef →
      DasOnbTomography.nhcrb d b θ ≤ ((d : ℝ) + 1) * DasOnbTomography.hcrb d b θ
