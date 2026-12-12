import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (n : ℕ) (G : SimpleGraph (Fin n)), G.Connected →
    ∀ (x : Fin n → Fin 3 → ℝ), (∀ i j, G.Adj i j → x i ≠ x j) →
      let Dart := {d : Fin n × Fin n // G.Adj d.1 d.2}
      letI : Fintype Dart := Fintype.ofFinite Dart
      let reverse : Dart → Dart := fun d =>
        ⟨(d.val.2, d.val.1), by
          apply G.symm.symm
          exact d.property⟩
      let orientedEdges : Finset Dart :=
        Finset.univ.filter (fun d => d.val.1 < d.val.2)
      let sourcePermutations : Finset (Equiv.Perm Dart) :=
        Finset.univ.filter (fun σ => ∀ d : Dart, (σ d).val.1 = d.val.1)
      let displacement : Dart → Fin 3 → ℝ := fun d k => x d.val.2 k - x d.val.1 k
      let direction : Dart → Fin 3 → ℝ := fun d k =>
        displacement d k / Real.sqrt
          (displacement d 0 ^ 2 + displacement d 1 ^ 2 + displacement d 2 ^ 2)
      let isUnitSpinor : Dart → (ℂ × ℂ) → Prop := fun d z =>
        let a := Complex.ofReal (direction d 0)
        let b := Complex.ofReal (direction d 1)
        let c := Complex.ofReal (direction d 2)
        Complex.normSq z.1 + Complex.normSq z.2 = 1 ∧
          c * z.1 + (a - Complex.I * b) * z.2 = z.1 ∧
          (a + Complex.I * b) * z.1 - c * z.2 = z.2
      let bracket : (ℂ × ℂ) → (ℂ × ℂ) → ℂ := fun u v => u.1 * v.2 - u.2 * v.1
      ∀ (ψ : Dart → ℂ × ℂ), (∀ d, isUnitSpinor d (ψ d)) →
        let numerator := sourcePermutations.sum (fun σ =>
          orientedEdges.prod (fun d => bracket (ψ (σ d)) (ψ (σ (reverse d)))))
        let denominator := orientedEdges.prod (fun d => bracket (ψ d) (ψ (reverse d)))
        (1 : ℝ) ≤ Complex.re (numerator / denominator)
