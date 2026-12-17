import Mathlib

noncomputable def erdos710MinLength (n : ℕ) : ℕ :=
  sInf {L : ℕ | ∃ f : Fin n ↪ ℕ,
    ∀ i : Fin n, n < f i ∧ f i < n + L ∧ (i.val + 1) ∣ f i}

def wishpool_target_prop : Prop :=
  Filter.Tendsto
    (fun n : ℕ =>
      (erdos710MinLength n : ℝ) / ((n : ℝ) * Real.sqrt (Real.log (n : ℝ))))
    Filter.atTop (nhds (Real.sqrt 2 / Real.exp 1))
