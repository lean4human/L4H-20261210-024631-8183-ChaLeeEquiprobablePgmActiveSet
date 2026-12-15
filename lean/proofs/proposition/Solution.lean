-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Measurement.EquiprobablePgmActiveSetRefutation

open scoped BigOperators Matrix MatrixOrder ComplexOrder

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro conjecture
  refine D5.S3.Quantum.Measurement.EquiprobablePgmActiveSetRefutation.result ?_
  intro k N ρ hN hρ htrace
  have hρ_psd : ∀ i : Fin N, (ρ i).PosSemidef := fun i => (hρ i).posSemidef
  exact conjecture k N ρ hN hρ_psd htrace
