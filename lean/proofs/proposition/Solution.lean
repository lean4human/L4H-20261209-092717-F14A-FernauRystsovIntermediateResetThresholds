-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S0.Automata.FernauRystsovIntermediateReset

theorem wishpool_solution : wishpool_target_prop := by
  intro r s m hlo hhi
  obtain ⟨A, B, hA, hB, hAB⟩ :=
    D5.S0.Automata.FernauRystsovIntermediateReset.result r s m hlo hhi
  exact ⟨Bool, Fin (r + 1), Fin (s + 1), A, B, inferInstance, ⟨false⟩,
    inferInstance, ⟨0⟩, inferInstance, ⟨0⟩, hA, hB, hAB⟩
