-- trureturing-ref: 6a75e45ffa17e072af804ba14016546336421869
import Target
import D5.S3.Combinatorics.Graph.EdgeColouring.IntervalOrder21.Optimum21

/-- Transfer the finite simple graph, all globally used colors, properness,
and the half-open local spectra to the pinned repository's representation.
The endpoint sets coincide definitionally. -/
private theorem linOrder21_to_upstream {s : ℕ} (G : LinOrder21Coloring s) :
    Nonempty (IntervalColoring.Coloring 21 s) :=
  ⟨⟨G.edges, G.color, G.ordered, G.palette, G.proper, G.covers,
    G.first, G.stop, G.spectrum⟩⟩

/-- The reverse transfer applies to the attaining coloring as well. -/
private theorem linOrder21_from_upstream {s : ℕ}
    (G : IntervalColoring.Coloring 21 s) : Nonempty (LinOrder21Coloring s) :=
  ⟨⟨G.edges, G.color, G.ordered, G.palette, G.proper, G.covers,
    G.first, G.stop, G.spectrum⟩⟩

/-- Retain the exact optimum under the paper's positive-span convention.
A positive span and global coverage ensure that the graph has an edge.
No connectivity or extra constraint on its isolated vertices is needed. -/
private theorem linOrder21_exact : IsGreatest linOrder21Attainable 34 := by
  have h := IntervalOrder21.exactOptimum21
  constructor
  · obtain ⟨G⟩ := h.1
    exact ⟨by decide, linOrder21_from_upstream G⟩
  · intro s hs
    obtain ⟨_, ⟨G⟩⟩ := hs
    exact h.2 (linOrder21_to_upstream G)

/-- Since the attaining span is 34 and every attainable span is at most 34,
35 cannot be the greatest attainable span. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hle : (35 : ℕ) ≤ 34 := linOrder21_exact.2 h.1
  omega
