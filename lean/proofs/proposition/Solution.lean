-- trureturing-ref: 28ebd83de70cc263bb273b1f5140cffafc25301c
import Target
import D5.S1.Words.Palindromes.ThueMorseAttainment

open D5.S1.Words.Palindromes.ThueMorse D5.S1.Words.Complexity

private theorem tmEqualCost_prefix_eq (n : ℕ) :
    ThueMorseEqualCost.prefixWord n = factor n 0 := rfl

private theorem tmEqualCost_pl_eq (w : List Bool) :
    ThueMorseEqualCost.pl w = D5.S1.Words.FridPrefix.PL w := rfl

private theorem tmEqualCost_cpl_eq (w : List Bool) :
    ThueMorseEqualCost.cpl w = combinedLength w := rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro K hK
  obtain ⟨n, hn, heq, hcost⟩ := unbounded_equal_cost K hK
  refine ⟨n, hn, ?_, ?_⟩
  · simpa only [tmEqualCost_prefix_eq, tmEqualCost_pl_eq, tmEqualCost_cpl_eq] using heq
  · simpa only [tmEqualCost_prefix_eq, tmEqualCost_pl_eq] using hcost
