import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace VerifiedMultiKrum.LinearAverageSingleByzantineFragility

/-- Blanchard et al., Proposition 1: one Byzantine worker hijacks the arithmetic
mean. Given honest sum `hsum` and worker count `n ≠ 0`, the vector
`v_byz = n * target - hsum` makes `(hsum + v_byz) / n` equal any chosen `target`. -/
theorem single_byzantine_worker_sets_global_mean_to_arbitrary_target
    (n hsum target : ℝ) (hn : n ≠ 0) :
    let v_byz := n * target - hsum
    (hsum + v_byz) / n = target := by
  dsimp
  field_simp
  ring

/-- The Byzantine payload that hits `target` makes the aggregate sum exactly `n * target`. -/
lemma single_byzantine_sum_equals_scaled_target (n hsum target : ℝ) :
    let v_byz := n * target - hsum
    hsum + v_byz = n * target := by
  dsimp
  ring

/-- The hijacked mean does not depend on which honest sum the Byzantine worker cancels. -/
lemma single_byzantine_mean_independent_of_honest_sum
    (n hsum₁ hsum₂ target : ℝ) (hn : n ≠ 0) :
    let v₁ := n * target - hsum₁
    let v₂ := n * target - hsum₂
    (hsum₁ + v₁) / n = (hsum₂ + v₂) / n := by
  dsimp
  field_simp
  ring

end VerifiedMultiKrum.LinearAverageSingleByzantineFragility
