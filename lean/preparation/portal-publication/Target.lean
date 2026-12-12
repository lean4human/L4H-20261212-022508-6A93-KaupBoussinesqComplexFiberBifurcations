import Mathlib

def wishpool_target_prop : Prop :=
  ∀ c : Polynomial ℝ,
    c.Monic → c.natDegree = 6 →
    (∃ roots : Fin 6 → ℝ, Function.Injective roots ∧ ∀ i, c.eval (roots i) = 0) →
    let Phase := Fin 4 → ℝ
    let Level := ℝ × ℝ
    let region : Set Phase := {x | (x 0) ^ 2 - 4 * x 1 < 0}
    let momentum : Phase → Level := fun x =>
      let w := x 0
      let z := x 1
      let pW := x 2
      let pZ := x 3
      let step : ℝ × ℝ → ℝ → ℝ × ℝ := fun g a =>
        (g.2 - w * g.1, a - z * g.1)
      let g5 := step (0, 1) (c.coeff 5)
      let g4 := step g5 (c.coeff 4)
      let g3 := step g4 (c.coeff 3)
      let g2 := step g3 (c.coeff 2)
      let g1 := step g2 (c.coeff 1)
      let g := step g1 (c.coeff 0)
      ((2 * pW * pZ + w * pZ ^ 2) / 2 + g.1,
        (-(pW ^ 2) - 2 * w * pW * pZ + (z - w ^ 2) * pZ ^ 2) / 2 - g.2)
    let separation : Level → Polynomial ℂ := fun v =>
      Polynomial.C (v.1 : ℂ) * Polynomial.X - Polynomial.C (v.2 : ℂ) -
        c.map (algebraMap ℝ ℂ)
    let fiber : Level → Set Phase := fun v => {x | x ∈ region ∧ momentum x = v}
    let marker : ℕ → ℂ := fun j => ⟨0, (j : ℝ) + 1⟩
    let model : ℕ → ℕ → Set (ℂ × ℂ) := fun b d =>
      {q | 0 < q.1.im ∧ q.2 ^ 2 =
        (Finset.range b).prod (fun j => q.1 - marker j) *
          (Finset.range d).prod (fun j => (q.1 - marker (b + j)) ^ 2)}
    let allowed : ℕ → ℕ → Prop := fun b d => b + 2 * d ≤ 3
    let locallyTrivial : Level → Prop := fun v =>
      ∃ neighborhood : Set Level, IsOpen neighborhood ∧ v ∈ neighborhood ∧
        ∃ trivialization :
          ↥{x : Phase | x ∈ region ∧ momentum x ∈ neighborhood} ≃ₜ
            (↥neighborhood × ↥(fiber v)),
          ∀ x, (trivialization x).1.val = momentum x.val
    let hasNodeChart : Phase → Prop := fun x =>
      ∃ (phaseOpen : Set Phase) (levelOpen : Set Level)
        (chartOpen : Set (ℂ × ℂ)) (parameterOpen : Set ℂ)
        (hx : x ∈ phaseOpen) (hv : momentum x ∈ levelOpen),
        IsOpen phaseOpen ∧ phaseOpen ⊆ region ∧ IsOpen levelOpen ∧
          IsOpen chartOpen ∧ IsOpen parameterOpen ∧
          ∃ (phaseChart : ↥phaseOpen ≃ₜ ↥chartOpen)
            (levelChart : ↥levelOpen ≃ₜ ↥parameterOpen),
            (phaseChart ⟨x, hx⟩).val = (0, 0) ∧
              (levelChart ⟨momentum x, hv⟩).val = 0 ∧
              ∀ y : ↥phaseOpen, ∃ hy : momentum y.val ∈ levelOpen,
                (phaseChart y).val.1 * (phaseChart y).val.2 =
                  (levelChart ⟨momentum y.val, hy⟩).val
    (∀ v : Level,
      ∃ simple multiple : Finset ℂ,
        (∀ a : ℂ, a ∈ simple ↔
          0 < a.im ∧ (separation v).eval a = 0 ∧ (separation v).derivative.eval a ≠ 0) ∧
        (∀ a : ℂ, a ∈ multiple ↔
          0 < a.im ∧ (separation v).eval a = 0 ∧ (separation v).derivative.eval a = 0) ∧
        allowed simple.card multiple.card ∧
        (∀ b d : ℕ, allowed b d →
          (Nonempty (↥(fiber v) ≃ₜ ↥(model b d)) ↔
            b = simple.card ∧ d = multiple.card))) ∧
    (∀ v : Level, locallyTrivial v ↔
      ∀ a : ℂ, (separation v).eval a = 0 → (separation v).derivative.eval a ≠ 0) ∧
    (∀ x : Phase, x ∈ region → ¬ Function.Surjective (fderiv ℝ momentum x) →
      hasNodeChart x)
