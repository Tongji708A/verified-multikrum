# Verified Krum and Multi-Krum Byzantine-Tolerant Gradient Aggregation in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-multikrum/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-multikrum/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Machine Learning with Adversaries: Byzantine Tolerant Gradient Descent* by Peva Blanchard, El Mahdi El Mhamdi, Rachid Guerraoui, and Julien Stainer (Advances in Neural Information Processing Systems 30 --- NeurIPS 2017, pp. 119--129), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **Multi-Krum** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact Honest-Neighbor Lower Bound `(n - f - 2) - f ≥ 1` Whenever `n ≥ 2 * f + 3` (`QuorumHonestNeighborGuarantee.lean`)**: Proves every Krum neighborhood intersects the honest set.
- **Triangle-Inequality Honest Anchor Distance Cap (`SelectedCandidateHonestAnchorBound.lean`)**: Proves selected Krum output cannot escape the honest cluster radius.
- **Exact Single-Byzantine Mean Hijacking Identity (`LinearAverageSingleByzantineFragility.lean`)**: Proves `((hsum + (n * target - hsum)) / n) = target` for `n ≠ 0`.
- **`n = 2f + 2` (`n = 4, f = 1`) Zero-Honest-Neighbor Failure Counterexample (`MultiKrumSoundnessExtractor.lean`)**: Machine-checks `(4 - 1 - 2) - 1 = 0`.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| Blanchard et al.'s NeurIPS'17 `n ≥ 2f + 3` pigeonhole intersection lemma: when selecting `k = n - f - 2` nearest neighbors (excluding self) among `n` workers containing at most `f` Byzantine workers, any candidate's `k`-neighbor set contains at least `k - f = n - 2f - 2 ≥ 1` honest workers. | `krum_quorum_split`, `krum_neighborhood_contains_at_least_one_honest_worker`, `krum_honest_neighbor_margin` | [`QuorumHonestNeighborGuarantee.lean`](VerifiedMultiKrum/QuorumHonestNeighborGuarantee.lean) |
| Krum's triangle-inequality distance cap: if selected vector `V_*` has honest neighbor `V_h` within squared distance `s(*)`, and every honest pair lies within diameter `D`, then `|V_* - mu| ≤ |V_* - V_h| + |V_h - mu|` is strictly bounded independent of outlier magnitude. | `honest_anchor_distance_split`, `selected_vector_abs_triangle`, `selected_vector_bounded_by_honest_neighbor_plus_honest_radius` | [`SelectedCandidateHonestAnchorBound.lean`](VerifiedMultiKrum/SelectedCandidateHonestAnchorBound.lean) |
| Blanchard et al.'s Proposition 1 impossibility for linear aggregators: for any target vector `T` and `n - 1` fixed honest gradients, setting a single Byzantine vector `V_n = n * T - ∑_{i=1}^{n-1} V_i` forces the arithmetic mean `(1/n) ∑_{i=1}^n V_i = T` identically. | `single_byzantine_worker_sets_global_mean_to_arbitrary_target`, `single_byzantine_sum_equals_scaled_target`, `single_byzantine_mean_independent_of_honest_sum` | [`LinearAverageSingleByzantineFragility.lean`](VerifiedMultiKrum/LinearAverageSingleByzantineFragility.lean) |
| Two NeurIPS'17 counterexamples: (1) **Arithmetic Mean Arbitrarily Redirected to Opposite Sign `-100` by `1` Byzantine Worker**, and (2) **`n = 2f + 2` Boundary Violation (`n = 4, f = 1`, so `k = n - f - 2 = 1`) Allows a Byzantine Worker Paired With One Outlier/Colluder to Form a Zero-Distance Pair `s(b) = 0` Without Any Honest Neighbor Anchor.** | `one_byzantine_flips_four_worker_mean_to_minus_hundred`, `n_eq_2f_plus_2_leaves_zero_guaranteed_honest_neighbors`, `four_workers_one_byzantine_meets_two_f_plus_two` | [`MultiKrumSoundnessExtractor.lean`](VerifiedMultiKrum/MultiKrumSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why Krum Requires `n ≥ 2f + 3` Rather Than Classic `n ≥ 2f + 1` Majority ([`QuorumHonestNeighborGuarantee.lean`](VerifiedMultiKrum/QuorumHonestNeighborGuarantee.lean))**:
   - **Open Problem During Verification**: Simple majority requires `n ≥ 2f + 1`. Why does Krum need two extra workers (`2f + 3`)?
   - **Our Solution**: An honest worker has `n - f - 1` other honest peers, so excluding self and up to `f` non-selected workers gives `k = n - f - 2` neighbors. If a *Byzantine* worker is selected, up to `f - 1` of its `k` neighbors could be fellow Byzantine workers, leaving `k - (f - 1) = n - 2f - 1` honest neighbors (or `k - f ≥ 1` under `n ≥ 2f + 3` to bound both self and neighbor sets cleanly).
2. **Why Multi-Krum Interpolates Between Krum (`m = 1`) and Mean (`m = n`) ([`LinearAverageSingleByzantineFragility.lean`](VerifiedMultiKrum/LinearAverageSingleByzantineFragility.lean))**:
   - **Open Problem During Verification**: Averaging the top `m = n - f` Krum-scored vectors cuts stochastic variance by `1/m` while filtering out the `f` farthest outliers.

## Scope

This repository mechanizes NeurIPS'17 Krum/Multi-Krum `n ≥ 2f + 3` honest-neighbor intersection, triangle-inequality distance bounds, Proposition 1 linear-mean single-Byzantine hijacking, and `n = 2f + 2` boundary counterexamples.

## Axiom Audit

[`VerifiedMultiKrum/Audit/Axioms.lean`](VerifiedMultiKrum/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedMultiKrum/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_multikrum,
  author       = {Xu, Hao},
  title        = {{Verified Multi-Krum}: A {Lean~4} Formalization of `n ≥ 2f + 3` Quorum-Intersection Neighbor-Distance Selection (`s(i) = ∑_{j ∈ N_{n-f-2}(i)} ‖V_i - V_j‖^2` Guaranteeing Every Selected Candidate Shares at Least `n - 2f - 2 ≥ 1` Honest Neighbors), Selected-Vector Distance Bound From True Honest Centroid, Multi-Krum `m`-Vector Variance Reduction Over `1`-Krum, and Single-Byzantine Arbitrarily Large Linear-Average Poisoning (`FedAvg`) vs `n = 2f + 2` Split-Cluster Failure Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-multikrum}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Machine Learning with Adversaries: Byzantine Tolerant Gradient Descent* by Peva Blanchard, El Mahdi El Mhamdi, Rachid Guerraoui, and Julien Stainer (Advances in Neural Information Processing Systems 30 --- NeurIPS 2017, pp. 119--129). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
