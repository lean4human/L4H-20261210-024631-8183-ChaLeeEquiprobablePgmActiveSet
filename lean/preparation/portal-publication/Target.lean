import Mathlib

open Matrix
open scoped BigOperators Matrix MatrixOrder ComplexOrder

/-- A finite POVM has positive semidefinite effects whose sum is the identity. -/
def EquiprobablePgmActiveSet.isPOVM {k N : ℕ}
    (E : Fin N → Matrix (Fin (k + 1)) (Fin (k + 1)) ℂ) : Prop :=
  (∀ i, (E i).PosSemidef) ∧ ∑ i, E i = 1

/-- The success probability for equal priors. -/
noncomputable def EquiprobablePgmActiveSet.success {d N : ℕ}
    (ρ E : Fin N → Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  ∑ i, (trace ((1 / (N : ℂ)) • ρ i * E i)).re

/-- The PGM score on A with the original priors. The real matrix power acts as zero
on the kernel of the positive semidefinite sum. -/
noncomputable def EquiprobablePgmActiveSet.pgmScore {d N : ℕ}
    (ρ : Fin N → Matrix (Fin d) (Fin d) ℂ) (A : Finset (Fin N)) : ℝ :=
  let S := ∑ j ∈ A, (1 / (N : ℂ)) • ρ j
  let R := S ^ (-(1 / 2) : ℝ)
  ∑ i ∈ A, (trace ((1 / (N : ℂ)) • ρ i * (R * ((1 / (N : ℂ)) • ρ i) * R))).re

/-- Cha and Lee, arXiv:2507.05778v2, Eq. (18), with the active labels of an optimal POVM. -/
def wishpool_target_prop : Prop :=
  ∀ (k N : ℕ) (ρ : Fin N → Matrix (Fin (k + 1)) (Fin (k + 1)) ℂ), 0 < N →
    (∀ i, (ρ i).PosSemidef) → (∀ i, trace (ρ i) = 1) →
      ∃ E : Fin N → Matrix (Fin (k + 1)) (Fin (k + 1)) ℂ,
        EquiprobablePgmActiveSet.isPOVM E ∧
        (∀ F, EquiprobablePgmActiveSet.isPOVM F →
          EquiprobablePgmActiveSet.success ρ F ≤ EquiprobablePgmActiveSet.success ρ E) ∧
        (((Finset.univ.filter fun i => E i ≠ 0).card : ℝ) - 1) *
            (EquiprobablePgmActiveSet.pgmScore ρ (Finset.univ.filter fun i => E i ≠ 0) -
              1 / N) ≤
          ((N : ℝ) - 1) * (EquiprobablePgmActiveSet.pgmScore ρ Finset.univ - 1 / N)
