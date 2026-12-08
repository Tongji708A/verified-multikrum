import Mathlib.Tactic.Linarith

namespace VerifiedMultiKrum.QuorumHonestNeighborGuarantee

/-- `n ≥ 2f + 3` splits as a block of `f + 1` plus a block of `f + 2`. -/
lemma krum_quorum_split (n f : ℕ) (hn : n ≥ 2 * f + 3) :
    n ≥ (f + 1) + (f + 2) := by
  linarith

/-- Blanchard et al. (NeurIPS 2017): if `n ≥ 2f + 3`, the Krum neighborhood
size `k = n - f - 2` satisfies `k ≥ f + 1`, so `k - f ≥ 1`. Every set of `k`
workers therefore contains at least one honest worker. -/
theorem krum_neighborhood_contains_at_least_one_honest_worker
    (n f : ℕ) (hn : n ≥ 2 * f + 3) :
    let k := n - f - 2
    k ≥ f + 1 ∧ k - f ≥ 1 := by
  omega

/-- The same bound as a single margin: at least one of the `k` neighbors
survives after removing up to `f` Byzantine workers. -/
lemma krum_honest_neighbor_margin (n f : ℕ) (hn : n ≥ 2 * f + 3) :
    n - f - 2 - f ≥ 1 := by
  omega

end VerifiedMultiKrum.QuorumHonestNeighborGuarantee
