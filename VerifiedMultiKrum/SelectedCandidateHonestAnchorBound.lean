import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace VerifiedMultiKrum.SelectedCandidateHonestAnchorBound

/-- Telescoping split of the selected-to-anchor gap through an honest neighbor. -/
lemma honest_anchor_distance_split (v_sel v_hon mu : ℝ) :
    v_sel - mu = (v_sel - v_hon) + (v_hon - mu) := by
  ring

/-- Absolute-value triangle bound on the same telescoping split. -/
lemma selected_vector_abs_triangle (v_sel v_hon mu : ℝ) :
    |v_sel - mu| ≤ |v_sel - v_hon| + |v_hon - mu| := by
  have h : v_sel - mu = (v_sel - v_hon) + (v_hon - mu) := by ring
  rw [h]
  exact abs_add_le (v_sel - v_hon) (v_hon - mu)

/-- Krum's triangle-inequality honest-anchor distance cap: a selected vector
within `R_nb` of an honest neighbor that itself lies within `R_hon` of `mu`
is at most `R_nb + R_hon` from `mu`. -/
theorem selected_vector_bounded_by_honest_neighbor_plus_honest_radius
    (v_sel v_hon mu R_nb R_hon : ℝ)
    (h_nb : |v_sel - v_hon| ≤ R_nb)
    (h_hon : |v_hon - mu| ≤ R_hon) :
    |v_sel - mu| ≤ R_nb + R_hon := by
  have h : v_sel - mu = (v_sel - v_hon) + (v_hon - mu) := by ring
  have h_abs : |v_sel - mu| ≤ |v_sel - v_hon| + |v_hon - mu| := by
    rw [h]
    exact abs_add_le (v_sel - v_hon) (v_hon - mu)
  linarith

end VerifiedMultiKrum.SelectedCandidateHonestAnchorBound
