import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum

namespace VerifiedMultiKrum.MultiKrumSoundnessExtractor

/-- NeurIPS 2017 counterexample: three honest updates of `1` and one Byzantine
update of `-403` reverse the four-worker arithmetic mean to `-100`. -/
theorem one_byzantine_flips_four_worker_mean_to_minus_hundred :
    (((1 : ℚ) + 1 + 1 + (-403)) / 4) = -100 := by
  norm_num

/-- When `n = 2f + 2` (here `n = 4`, `f = 1`), the Multi-Krum honest-neighbor
count `(n - f - 2) - f` is zero, so no honest neighbor is guaranteed. -/
theorem n_eq_2f_plus_2_leaves_zero_guaranteed_honest_neighbors :
    let n : ℕ := 4
    let f : ℕ := 1
    (n - f - 2) - f = 0 := by
  decide

/-- The same concrete parameters sit on the boundary `n = 2 * f + 2`. -/
lemma four_workers_one_byzantine_meets_two_f_plus_two :
    let n : ℕ := 4
    let f : ℕ := 1
    n = 2 * f + 2 := by
  decide

end VerifiedMultiKrum.MultiKrumSoundnessExtractor
