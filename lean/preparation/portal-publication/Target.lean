import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (m N : ℕ) (σ : Fin m → Fin m) (κ : Fin m → ℝ) (K : ℝ)
    (A : Fin N → Fin m → ℝ) (f : Fin N → Set.Ioo (0 : ℝ) 1 → ℝ),
    0 < m →
    (∀ z, σ (σ z) = z) →
    (∀ z, 0 < κ z) →
    (∀ z, κ z * κ (σ z) = K) →
    LinearIndependent ℝ f →
    let B : Fin N → Fin m → ℝ := fun ν z => κ z * A ν (σ z)
    let r := Real.sqrt K
    let plusAmplitude : Fin N → Fin m → ℝ := fun ν z => A ν z + B ν z / r
    let minusAmplitude : Fin N → Fin m → ℝ := fun ν z => A ν z - B ν z / r
    (∀ z γ, 0 < Finset.univ.sum (fun ν => f ν γ * (A ν z + B ν z))) →
    ((∀ (π : Fin m → ℝ) (c : ℝ),
        (∀ z, 0 ≤ π z) → Finset.univ.sum π = 1 → c ≠ 1 / (1 + r) →
        ∃ ν, Finset.univ.sum (fun z => π z * ((1 - c) * A ν z - c * B ν z)) ≠ 0) ↔
      ∀ S : Finset (Fin m), S.Nonempty → (∀ z ∈ S, σ z ∈ S) →
        ¬ ∃ a b : Fin m → ℝ,
          (∀ z ∈ S, 1 ≤ a z) ∧
          ∀ ν : Fin N,
            S.sum (fun z => a z * plusAmplitude ν z) =
              S.sum (fun z => b z * minusAmplitude ν z))
