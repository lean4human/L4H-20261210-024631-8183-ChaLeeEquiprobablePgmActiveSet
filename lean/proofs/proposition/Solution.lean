-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Measurement.EquiprobablePgmActiveSetRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro conjecture
  apply D5.S3.Quantum.Measurement.EquiprobablePgmActiveSetRefutation.result
  intro k N ρ hN hρ htrace
  exact conjecture k N ρ hN (fun i => (hρ i).posSemidef) htrace
