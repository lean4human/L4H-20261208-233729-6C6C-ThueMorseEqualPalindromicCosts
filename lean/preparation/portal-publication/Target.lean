import Mathlib

/-!
Definitions adapted from Trureturing, Apache-2.0.
Source revision: 28ebd83de70cc263bb273b1f5140cffafc25301c.
-/

/-- The zero-indexed Thue–Morse word, with false = a, true = b. -/
def ThueMorseEqualCost.bit : ℕ → Bool :=
  Nat.binaryRec false fun b _ parity => b != parity

/-- The literal prefix of length n, beginning with position zero. -/
def ThueMorseEqualCost.prefixWord (n : ℕ) : List Bool :=
  (List.range n).map fun i => ThueMorseEqualCost.bit (0 + i)

/-- The ordinary reversal palindrome or the exchange-reversal antipalindrome. -/
def ThueMorseEqualCost.allowed (w : List Bool) : Prop :=
  List.Palindrome w ∨ w = w.reverse.map Bool.not

/-- Exactly k nonempty consecutive factors, each satisfying P. -/
def ThueMorseEqualCost.factors (P : List Bool → Prop) (w : List Bool) (k : ℕ) : Prop :=
  ∃ ps : List (List Bool), ps.flatten = w ∧ ps.length = k ∧
    ∀ p ∈ ps, p ≠ [] ∧ P p

/-- Singleton factors guarantee existence for either of the two factor languages. -/
private theorem tmEqualCost_factors_exist (P : List Bool → Prop)
    (hP : ∀ b : Bool, P [b]) (w : List Bool) :
    ∃ k, ThueMorseEqualCost.factors P w k := by
  refine ⟨w.length, w.map (fun a => [a]), ?_, by simp, ?_⟩
  · induction w with
    | nil => rfl
    | cons a w ih => simpa using congrArg (List.cons a) ih
  · intro p hp
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp hp
    exact ⟨by simp, hP a⟩

/-- The ordinary palindromic length is an actual minimum. -/
noncomputable def ThueMorseEqualCost.pl (w : List Bool) : ℕ := by
  classical
  exact Nat.find (tmEqualCost_factors_exist List.Palindrome List.Palindrome.singleton w)

/-- The combined palindrome–antipalindrome length is an actual minimum. -/
noncomputable def ThueMorseEqualCost.cpl (w : List Bool) : ℕ := by
  classical
  exact Nat.find (tmEqualCost_factors_exist ThueMorseEqualCost.allowed
    (fun b => Or.inl (List.Palindrome.singleton b)) w)

open ThueMorseEqualCost in
/-- Equal mixed and ordinary palindromic lengths on prefixes of arbitrarily large cost. -/
def wishpool_target_prop : Prop :=
  ∀ K : ℕ, 1 ≤ K → ∃ n : ℕ, 1 ≤ n ∧
    cpl (prefixWord n) = pl (prefixWord n) ∧ K ≤ pl (prefixWord n)
