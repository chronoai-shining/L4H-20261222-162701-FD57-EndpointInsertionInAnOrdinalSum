import Mathlib.Data.Real.Basic
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Finset.Lattice.Union
import Mathlib.Logic.Relation

variable {α : Type} [PartialOrder α]

def LinExt (s : Finset α) : Type :=
  {g : s ≃ Fin s.card // ∀ i j : s, (i : α) < (j : α) → g i < g j}

noncomputable def numLE (s : Finset α) : ℕ := Nat.card (LinExt s)

def Endpoints (s : Finset α) (x y : α) : Prop :=
  x ∈ s ∧ y ∈ s ∧ x ≠ y ∧
  (∀ z ∈ s, ¬ z < x) ∧ (∀ z ∈ s, ¬ y < z)

def Incomp (x y : α) : Prop := ¬ x ≤ y ∧ ¬ y ≤ x

variable [DecidableEq α]

def sQ (s : Finset α) (x y : α) : Finset α := (s.erase x).erase y

noncomputable def R (s : Finset α) (x y : α) : ℝ :=
  ((numLE s : ℝ) * numLE (sQ s x y)) /
    ((numLE (s.erase x) : ℝ) * numLE (s.erase y))

noncomputable def r (s : Finset α) (x y : α) : ℝ :=
  ((s.card : ℝ) - 1) / (s.card : ℝ) * R s x y

def OrdinalFamily (s D U : Finset α) (x y : α) : Prop :=
  Endpoints s x y ∧ Incomp x y ∧ sQ s x y = D ∪ U ∧ Disjoint D U ∧
  (∀ d ∈ D, ∀ t ∈ U, d < t) ∧
  (∀ z ∈ s, x < z ↔ z ∈ U) ∧
  (∀ z ∈ s, z < y ↔ z ∈ D)

def wishpool_target_prop : Prop :=
  ∀ (α : Type) [DecidableEq α] [PartialOrder α]
    (s D U : Finset α) (x y : α), OrdinalFamily s D U x y →
    let k := D.card
    let m := U.card
    let Q := sQ s x y
    numLE s = ((k + 1) * (m + 1) + 1) * numLE Q ∧
    numLE (s.erase x) = (m + 1) * numLE Q ∧
    numLE (s.erase y) = (k + 1) * numLE Q ∧
    r s x y =
      (1 + 1 / (((k : ℝ) + 1) * ((m : ℝ) + 1))) *
        (((k : ℝ) + (m : ℝ) + 1) / ((k : ℝ) + (m : ℝ) + 2))
