import Mathlib

open Matrix
open scoped ComplexConjugate

noncomputable def ErewGoldsteinSIC.omega (d : ℕ) : ℂ :=
  Complex.exp (2 * Real.pi * Complex.I / d)

noncomputable def ErewGoldsteinSIC.zeta (d : ℕ) : ℂ :=
  Complex.exp (Real.pi * Complex.I / d)

noncomputable def ErewGoldsteinSIC.shiftMatrix (d : ℕ) [NeZero d] : Matrix (ZMod d) (ZMod d) ℂ :=
  Matrix.circulant (fun i => if i = 1 then 1 else 0)

noncomputable def ErewGoldsteinSIC.clockMatrix (d : ℕ) : Matrix (ZMod d) (ZMod d) ℂ :=
  Matrix.diagonal (fun i => ErewGoldsteinSIC.omega d ^ i.val)

noncomputable def ErewGoldsteinSIC.displacement (d : ℕ) [NeZero d] (a b : ZMod d) :
    Matrix (ZMod d) (ZMod d) ℂ :=
  ErewGoldsteinSIC.shiftMatrix d ^ a.val * ErewGoldsteinSIC.clockMatrix d ^ b.val

noncomputable def ErewGoldsteinSIC.pauliGroup (d : ℕ) [NeZero d] : Set (Matrix (ZMod d) (ZMod d) ℂ) :=
  Set.range fun t : ZMod 2 × ZMod d × ZMod d × ZMod d =>
    ((-1 : ℂ) ^ t.1.val * ErewGoldsteinSIC.zeta d ^ t.2.1.val) •
      ErewGoldsteinSIC.displacement d t.2.2.1 t.2.2.2

noncomputable def ErewGoldsteinSIC.cliffordGroup (d : ℕ) [NeZero d] : Set (Matrix (ZMod d) (ZMod d) ℂ) :=
  {U | U ∈ Matrix.unitaryGroup (ZMod d) ℂ ∧
    (fun P => U * P * Uᴴ) '' ErewGoldsteinSIC.pauliGroup d = ErewGoldsteinSIC.pauliGroup d}

noncomputable def ErewGoldsteinSIC.specialClifford (d : ℕ) [NeZero d] : Set (Matrix (ZMod d) (ZMod d) ℂ) :=
  {U | U ∈ ErewGoldsteinSIC.cliffordGroup d ∧ Matrix.det U = 1}

noncomputable def ErewGoldsteinSIC.Lambda (d : ℕ) [NeZero d] : Set ℂ :=
  {μ | ∃ U ∈ ErewGoldsteinSIC.specialClifford d,
    Module.End.HasEigenvalue (Matrix.toLin' U) μ}

noncomputable def ErewGoldsteinSIC.eigenphaseClifford (d : ℕ) [NeZero d] : Set (Matrix (ZMod d) (ZMod d) ℂ) :=
  {V | ∃ μ ∈ ErewGoldsteinSIC.Lambda d, ∃ U ∈ ErewGoldsteinSIC.specialClifford d, V = μ • U}

noncomputable def ErewGoldsteinSIC.invariantSubspace {d : ℕ} [NeZero d]
    (S : Set (Matrix (ZMod d) (ZMod d) ℂ)) : Submodule ℂ (ZMod d → ℂ) :=
  ⨅ U ∈ S, LinearMap.ker (Matrix.toLin' U - LinearMap.id)

noncomputable def ErewGoldsteinSIC.IsNormalized {d : ℕ} [NeZero d] (ψ : ZMod d → ℂ) : Prop :=
  star ψ ⬝ᵥ ψ = 1

noncomputable def ErewGoldsteinSIC.IsSICFiducial (d : ℕ) [NeZero d] (ψ : ZMod d → ℂ) : Prop :=
  ErewGoldsteinSIC.IsNormalized ψ ∧ ∀ a b : ZMod d, (a, b) ≠ (0, 0) →
    ‖star ψ ⬝ᵥ (ErewGoldsteinSIC.displacement d a b *ᵥ ψ)‖ = 1 / Real.sqrt (d + 1)

/-- A normalized vector whose line is the common fixed space of a finite unitary subgroup. -/
noncomputable def ErewGoldsteinSIC.IsCliffordStabilizerState (d : ℕ) [NeZero d] (ψ : ZMod d → ℂ) : Prop :=
  ErewGoldsteinSIC.IsNormalized ψ ∧ ∃ S : Set (Matrix (ZMod d) (ZMod d) ℂ),
    S ⊆ ErewGoldsteinSIC.eigenphaseClifford d ∧ S.Finite ∧
    (∀ U ∈ S, U ∈ Matrix.unitaryGroup (ZMod d) ℂ) ∧ 1 ∈ S ∧
    (∀ U ∈ S, ∀ V ∈ S, U * V ∈ S) ∧ (∀ U ∈ S, Uᴴ ∈ S) ∧
    ErewGoldsteinSIC.invariantSubspace S = Submodule.span ℂ {ψ}

/-- Erew and Goldstein, Conjecture 1 in prime dimensions. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (hd : d.Prime),
    letI : NeZero d := ⟨hd.ne_zero⟩
    ∀ ψ : ZMod d → ℂ,
      ErewGoldsteinSIC.IsSICFiducial d ψ → ErewGoldsteinSIC.IsCliffordStabilizerState d ψ
