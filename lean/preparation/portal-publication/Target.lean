import Mathlib.Algebra.CharP.Lemmas
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.Ring.Periodic
import Mathlib.Analysis.Convex.Hull
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.Index
import Mathlib.Tactic


open scoped BigOperators


/-- Coordinate changes by one, with every other coordinate fixed. -/
private def WilliamsTorusQuestionSixTarget.gridAdjacent {m : ℕ} (x y : Fin m → ℤ) : Prop :=
  ∃ i : Fin m, (y i = x i + 1 ∨ y i = x i - 1) ∧ ∀ j ≠ i, y j = x j

private def WilliamsTorusQuestionSixTarget.independentExactCover (m r : ℕ) (C : Set (Fin m → ℤ)) : Prop :=
  (∀ ⦃x y : Fin m → ℤ⦄, x ∈ C → y ∈ C → ¬ WilliamsTorusQuestionSixTarget.gridAdjacent x y) ∧
  (∀ x ∉ C, Nat.card {y : Fin m → ℤ // WilliamsTorusQuestionSixTarget.gridAdjacent x y ∧ y ∈ C} = r)


private def WilliamsTorusQuestionSixTarget.indicator (b color : Bool) : ℕ := if color = b then 1 else 0

private def WilliamsTorusQuestionSixTarget.population {V : Type*} [Fintype V] (color : V → Bool) (b : Bool) : ℕ :=
  ∑ v, WilliamsTorusQuestionSixTarget.indicator b (color v)

private def WilliamsTorusQuestionSixTarget.walkCount {V D : Type*} [Fintype V] [Fintype D] [Add V] (moves : D → V)
    (color : V → Bool) (b : Bool) : ℕ :=
  ∑ v, ∑ i, ∑ j, WilliamsTorusQuestionSixTarget.indicator b (color v) * WilliamsTorusQuestionSixTarget.indicator b (color (v + moves i)) *
    WilliamsTorusQuestionSixTarget.indicator b (color (v + moves i + moves j))


private abbrev WilliamsTorusQuestionSixTarget.Torus (m n : ℕ) := Fin m → ZMod n
private abbrev WilliamsTorusQuestionSixTarget.Direction (m : ℕ) := Fin m × Bool

-- Each of the 2m directions selects one neighbor on a torus of side at least four.
private def WilliamsTorusQuestionSixTarget.move {m n : ℕ} (d : WilliamsTorusQuestionSixTarget.Direction m) (j : Fin m) : ZMod n :=
  if j = d.1 then (if d.2 then 1 else -1) else 0

private noncomputable def WilliamsTorusQuestionSixTarget.survival {m n : ℕ} [NeZero n] (color : WilliamsTorusQuestionSixTarget.Torus m n → Bool)
    (b : Bool) : ℝ :=
  (WilliamsTorusQuestionSixTarget.walkCount (WilliamsTorusQuestionSixTarget.move (m := m) (n := n)) color b : ℝ) /
    ((2 * (m : ℝ)) ^ 2 * (WilliamsTorusQuestionSixTarget.population color b : ℝ))

private def WilliamsTorusQuestionSixTarget.balanced {m n : ℕ} [NeZero n] (color : WilliamsTorusQuestionSixTarget.Torus m n → Bool) : Prop :=
  WilliamsTorusQuestionSixTarget.population color true = WilliamsTorusQuestionSixTarget.population color false

-- Gray–Johnson's criterion uses coordinatewise approximation by balanced colorings.
private def WilliamsTorusQuestionSixTarget.grayJohnson (m : ℕ) : Set (ℝ × ℝ) :=
  {p | ∀ ε : ℝ, 0 < ε →
    ∃ (n : ℕ) (_ : 4 ≤ n) (_ : 2 ∣ n) (hn : NeZero n)
        (color : WilliamsTorusQuestionSixTarget.Torus m n → Bool),
      @WilliamsTorusQuestionSixTarget.balanced m n hn color ∧
      |@WilliamsTorusQuestionSixTarget.survival m n hn color true - p.1| < ε ∧
      |@WilliamsTorusQuestionSixTarget.survival m n hn color false - p.2| < ε}

private def WilliamsTorusQuestionSixTarget.allowed (m r : ℕ) : Prop :=
  r ≤ 2 * m ∧ ∃ C, WilliamsTorusQuestionSixTarget.independentExactCover m r C

private noncomputable def WilliamsTorusQuestionSixTarget.vertexValue (m r : ℕ) : ℝ := 1 - (r : ℝ) / (2 * (m : ℝ))

private def WilliamsTorusQuestionSixTarget.generators (m : ℕ) : Set (ℝ × ℝ) :=
  {p | ∃ r : ℕ, WilliamsTorusQuestionSixTarget.allowed m r ∧
    (p = (WilliamsTorusQuestionSixTarget.vertexValue m r, (WilliamsTorusQuestionSixTarget.vertexValue m r) ^ 2) ∨
     p = ((WilliamsTorusQuestionSixTarget.vertexValue m r) ^ 2, WilliamsTorusQuestionSixTarget.vertexValue m r))}


/-- Williams, Question 6. The same equality is proposed in every dimension at least two. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 2 ≤ m →
    WilliamsTorusQuestionSixTarget.grayJohnson m =
      convexHull ℝ (WilliamsTorusQuestionSixTarget.generators m)
