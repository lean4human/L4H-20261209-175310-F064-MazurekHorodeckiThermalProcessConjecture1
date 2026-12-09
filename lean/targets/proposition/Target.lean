import Mathlib.Analysis.Convex.Extreme
import Mathlib.LinearAlgebra.Matrix.Stochastic

open scoped BigOperators Matrix

/-- Column-stochastic matrices preserving the Gibbs weights. -/
def MazurekHorodeckiThermalProcess.thermalProcesses {d : ℕ} (g : Fin d → ℝ) :
    Set (Matrix (Fin d) (Fin d) ℝ) :=
  {T | T ∈ Matrix.colStochastic ℝ (Fin d) ∧ T *ᵥ g = g}

/-- A thermal process acts on fewer than all levels when it fixes a level. -/
def MazurekHorodeckiThermalProcess.actsOnFewerLevels {d : ℕ}
    (T : Matrix (Fin d) (Fin d) ℝ) : Prop :=
  ∃ k, T k k = 1

/-- Self-duality under the Gibbs-weighted conjugation. -/
def MazurekHorodeckiThermalProcess.selfDual {d : ℕ} (g : Fin d → ℝ)
    (T : Matrix (Fin d) (Fin d) ℝ) : Prop :=
  ∀ i j, T i j * g j = T j i * g i

/-- The levels have no nontrivial block diagonal splitting for this process. -/
def MazurekHorodeckiThermalProcess.irreducible {d : ℕ}
    (T : Matrix (Fin d) (Fin d) ℝ) : Prop :=
  ¬ ∃ S : Finset (Fin d), S.Nonempty ∧ Sᶜ.Nonempty ∧
    ∀ i j, ((i ∈ S ∧ j ∉ S) ∨ (i ∉ S ∧ j ∈ S)) → T i j = 0

/-- Mazurek and Horodecki, arXiv:1707.06869v2, §IV.B, Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (hd : 2 ≤ d) (g : Fin d → ℝ),
    (∀ i, 0 < g i) →
    (∀ i, g i ≤ g ⟨0, by omega⟩) →
    ∀ A B C : Matrix (Fin d) (Fin d) ℝ,
      A ∈ Set.extremePoints ℝ (MazurekHorodeckiThermalProcess.thermalProcesses g) →
      B ∈ Set.extremePoints ℝ (MazurekHorodeckiThermalProcess.thermalProcesses g) →
      C ∈ Set.extremePoints ℝ (MazurekHorodeckiThermalProcess.thermalProcesses g) →
      C = A * B →
      MazurekHorodeckiThermalProcess.actsOnFewerLevels A →
      MazurekHorodeckiThermalProcess.actsOnFewerLevels B →
      MazurekHorodeckiThermalProcess.irreducible C →
      ¬ MazurekHorodeckiThermalProcess.selfDual g C
