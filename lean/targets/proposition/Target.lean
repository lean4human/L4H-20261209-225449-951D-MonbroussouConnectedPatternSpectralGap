import Mathlib

open scoped BigOperators
open Matrix Finset

/-- The computational basis in the weight-k sector. -/
abbrev MonbroussouSpectralGap.Choice (n k : ℕ) := {s : Finset (Fin n) // s.card = k}

/-- A gate exchanges its two qubits, including on the sectors it fixes. -/
def MonbroussouSpectralGap.swapConfig {n k : ℕ} (a b : Fin n)
    (s : MonbroussouSpectralGap.Choice n k) : MonbroussouSpectralGap.Choice n k :=
  Set.powersetCard.map k (Equiv.swap a b).toEmbedding s

/-- Squared RBS/FBS entries at angle π/4; the FBS signs disappear on squaring. -/
noncomputable def MonbroussouSpectralGap.gateMatrix {n k : ℕ} (a b : Fin n) :
    Matrix (MonbroussouSpectralGap.Choice n k) (MonbroussouSpectralGap.Choice n k) ℝ :=
  fun s t => (if s = t then 1 / 2 else 0) +
    (if s = MonbroussouSpectralGap.swapConfig a b t then 1 / 2 else 0)

/-- The first gate in the list acts first on a column vector. -/
noncomputable def MonbroussouSpectralGap.patternMatrix {n k : ℕ} (pat : List (Fin n × Fin n)) :
    Matrix (MonbroussouSpectralGap.Choice n k) (MonbroussouSpectralGap.Choice n k) ℝ :=
  (pat.map fun e => MonbroussouSpectralGap.gateMatrix e.1 e.2).reverse.prod

/-- The undirected qubit graph, with an edge in either orientation for each gate. -/
def MonbroussouSpectralGap.qubitGraph {n : ℕ} (pat : List (Fin n × Fin n)) : SimpleGraph (Fin n) :=
  SimpleGraph.fromRel (fun x y => (x, y) ∈ pat)

/-- The source's bidirectional strong connectivity, with distinct gate endpoints. -/
def MonbroussouSpectralGap.connectedPattern {n : ℕ} (pat : List (Fin n × Fin n)) : Prop :=
  (∀ e ∈ pat, e.1 ≠ e.2) ∧ (MonbroussouSpectralGap.qubitGraph pat).Connected

/-- Conjecture F1 on the nontrivial fixed-weight sectors. -/
def wishpool_target_prop : Prop :=
  ∀ (k c a : ℕ), 1 ≤ k → ∀ pat : (n : ℕ) → List (Fin n × Fin n),
    (∀ n, 2 ≤ n →
      MonbroussouSpectralGap.connectedPattern (pat n) ∧ (pat n).length ≤ c * n ^ a) →
    ∃ d : ℝ, 0 < d ∧ ∃ b : ℕ, ∀ n, k < n → 2 ≤ n →
    ∀ (μ : ℂ) (v : MonbroussouSpectralGap.Choice n k → ℂ), v ≠ 0 → ∑ s, v s = 0 →
      (MonbroussouSpectralGap.patternMatrix (pat n)).map (fun x : ℝ => (x : ℂ)) *ᵥ v = μ • v →
      ‖μ‖ ≤ 1 - d / (n : ℝ) ^ b
