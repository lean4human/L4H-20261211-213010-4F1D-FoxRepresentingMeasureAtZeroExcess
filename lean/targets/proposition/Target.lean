import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (p q : ℕ) (A a : Fin p → ℝ) (B b : Fin q → ℝ),
    0 < p → 0 < q →
    (∀ i, 0 < A i) → (∀ j, 0 < B j) →
    (∀ i, 0 ≤ a i) → (∀ j, 0 ≤ b j) →
    let mu : ℝ :=
      Finset.univ.sum b - Finset.univ.sum a + ((p : ℝ) - (q : ℝ)) / 2
    let rho : ℝ :=
      (Finset.univ.prod fun i => Real.rpow (A i) (A i)) /
        (Finset.univ.prod fun j => Real.rpow (B j) (B j))
    let P : ℝ → ℝ := fun u =>
      (Finset.univ.sum fun i => Real.exp (-(a i * u / A i)) / (1 - Real.exp (-u / A i))) -
        (Finset.univ.sum fun j => Real.exp (-(b j * u / B j)) / (1 - Real.exp (-u / B j)))
    mu = 0 → Finset.univ.sum A = Finset.univ.sum B → rho ≤ 1 →
    (∀ u : ℝ, 0 < u → 0 ≤ P u) →
    let gammaRatio : ℂ → ℂ := fun s =>
      (Finset.univ.prod fun i => Complex.Gamma ((A i : ℂ) * s + (a i : ℂ))) /
        (Finset.univ.prod fun j => Complex.Gamma ((B j : ℂ) * s + (b j : ℂ)))
    let kernel : ℝ → ℂ → ℂ := fun z s =>
      gammaRatio s * Complex.exp (-s * (Real.log z : ℂ))
    let leftLoop : ℝ → ℝ → ℂ := fun z R =>
      let horizontalMeasure := (MeasureTheory.volume : MeasureTheory.Measure ℝ).restrict
        (Set.Icc (-R) 1)
      let verticalMeasure := (MeasureTheory.volume : MeasureTheory.Measure ℝ).restrict
        (Set.Icc (-1) 1)
      let lower := MeasureTheory.integral horizontalMeasure
        (fun v : ℝ => kernel z ((v : ℂ) - Complex.I))
      let vertical := MeasureTheory.integral verticalMeasure
        (fun v : ℝ => Complex.I * kernel z (1 + (v : ℂ) * Complex.I))
      let upper := MeasureTheory.integral horizontalMeasure
        (fun v : ℝ => kernel z ((v : ℂ) + Complex.I))
      (lower + vertical - upper) / (2 * (Real.pi : ℂ) * Complex.I)
    let t0 := Real.log (1 / rho)
    let densityDomain := Set.Ioi t0
    ∃ (mass : ℝ) (H : ℝ → ℝ),
      0 < mass ∧
      (∀ z : ℝ, 0 < z → z < rho →
        0 ≤ H z ∧ Filter.Tendsto (leftLoop z) Filter.atTop (nhds (H z : ℂ))) ∧
      ∀ x : ℝ, 0 < x →
        let integrand : ℝ → ℝ := fun t => Real.exp (-(t * x)) * H (Real.exp (-t))
        MeasureTheory.IntegrableOn integrand densityDomain MeasureTheory.volume ∧
          gammaRatio (x : ℂ) =
            ↑(mass * Real.exp (-(t0 * x)) +
              MeasureTheory.integral (MeasureTheory.volume.restrict densityDomain) integrand)
