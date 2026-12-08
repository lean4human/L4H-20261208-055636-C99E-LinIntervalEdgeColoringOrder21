import Mathlib

/-- Each unordered pair of distinct vertices has a unique increasing representative
on the labeled vertex set Fin 21. -/
def linOrder21Ends (e : Fin 21 × Fin 21) : Finset (Fin 21) := {e.1, e.2}

/-- Interval edge-colorings of finite simple graphs with exactly 21 vertices.
The graph may be disconnected or have isolated vertices. -/
structure LinOrder21Coloring (span : ℕ) where
  edges : Finset (Fin 21 × Fin 21)
  color : (Fin 21 × Fin 21) → ℕ
  ordered : ∀ e ∈ edges, e.1 < e.2
  palette : ∀ e ∈ edges, 1 ≤ color e ∧ color e ≤ span
  proper : ∀ e ∈ edges, ∀ f ∈ edges, ∀ v ∈ linOrder21Ends e,
    v ∈ linOrder21Ends f → color e = color f → e = f
  covers : ∀ t : ℕ, 1 ≤ t → t ≤ span → ∃ e ∈ edges, color e = t
  first : Fin 21 → ℕ
  stop : Fin 21 → ℕ
  spectrum : ∀ v : Fin 21, ∀ t : ℕ,
    (∃ e ∈ edges, color e = t ∧ v ∈ linOrder21Ends e) ↔
      first v ≤ t ∧ t < stop v

/-- Positive attainable spans, as in Lin's definition (at least one edge). -/
def linOrder21Attainable : Set ℕ :=
  {s | 0 < s ∧ Nonempty (LinOrder21Coloring s)}

/-- The order-21 instance of Lin's question M(n) = W*(n).
Lemma 3.6 gives D(21) = 5 and W*(21) = 2 * 21 - 2 - 5 = 35. -/
def wishpool_target_prop : Prop :=
  IsGreatest linOrder21Attainable 35
