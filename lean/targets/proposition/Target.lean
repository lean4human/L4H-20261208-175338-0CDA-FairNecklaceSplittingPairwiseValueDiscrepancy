import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Fintype.Basic

open scoped BigOperators

/-- Positions of one colour on the open necklace. -/
def necklaceColourClass {n k : ℕ} (colour : Fin n → Fin k) (c : Fin k) :
    Finset (Fin n) :=
  Finset.univ.filter (fun bead => colour bead = c)

/-- Positions assigned to one recipient. -/
def necklaceBundle {n t : ℕ} (owner : Fin n → Fin t) (recipient : Fin t) :
    Finset (Fin n) :=
  Finset.univ.filter (fun bead => owner bead = recipient)

/-- Count changes of recipient between successive positions. -/
def necklaceCutCount {n t : ℕ} (owner : Fin n → Fin t) : ℕ :=
  (Finset.univ.filter (fun bead : Fin n =>
    if h : bead.val + 1 < n then owner bead ≠ owner ⟨bead.val + 1, h⟩
    else False)).card

/-- Largest bead value on the entire necklace, with zero for the empty necklace. -/
noncomputable def necklaceMaximumValue {n : ℕ} (value : Fin n → ℝ) : ℝ :=
  if h : (Finset.univ : Finset (Fin n)).Nonempty then Finset.univ.sup' h value else 0

/-- Total value of a recipient's bundle under the common valuation. -/
def necklaceBundleValue {n t : ℕ} (value : Fin n → ℝ) (owner : Fin n → Fin t)
    (recipient : Fin t) : ℝ :=
  ∑ bead ∈ necklaceBundle owner recipient, value bead

/-- The displayed pairwise discrepancy formulation of Question 6.1, second question. -/
def wishpool_target_prop : Prop :=
  ∀ (t : ℕ), 2 ≤ t →
    ∃ discrepancy : ℝ, 0 ≤ discrepancy ∧
      ∀ (n k : ℕ) (colour : Fin n → Fin k) (value : Fin n → ℝ),
        1 ≤ k →
        (∀ bead, 0 ≤ value bead) →
        (∀ c, t ∣ (necklaceColourClass colour c).card) →
        ∃ owner : Fin n → Fin t,
          (∀ (c : Fin k) (i j : Fin t),
            ((necklaceBundle owner i) ∩ (necklaceColourClass colour c)).card =
            ((necklaceBundle owner j) ∩ (necklaceColourClass colour c)).card) ∧
          necklaceCutCount owner ≤ (t - 1) * (k + 1) ∧
          ∀ i j : Fin t,
            |necklaceBundleValue value owner i - necklaceBundleValue value owner j| ≤
              discrepancy * necklaceMaximumValue value
