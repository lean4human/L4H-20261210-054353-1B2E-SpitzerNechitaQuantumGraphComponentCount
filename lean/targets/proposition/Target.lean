import Mathlib

open scoped BigOperators

abbrev QuantumGraphComponentCount.Mat (n : ℕ) := Matrix (Fin n) (Fin n) ℂ

open QuantumGraphComponentCount

/-- The diagonal coordinates and the unordered pairs index the blocks of the realignment. -/
noncomputable def QuantumGraphComponentCount.realignedProjector {n : ℕ}
    (A C : Mat n) (d : Fin n → ℂ) : Matrix (Fin n × Fin n) (Fin n × Fin n) ℂ :=
  fun p q =>
    if p.1 = p.2 then
      if q = (p.1, p.1) then d p.1 else 0
    else if q = p then A p.1 p.2
    else if q = (p.2, p.1) then C p.1 p.2 else 0

/-- The inverse realignment of the projector, applied to a matrix. -/
noncomputable def QuantumGraphComponentCount.adjacency {n : ℕ}
    (A C : Mat n) (d : Fin n → ℂ) (Z : Mat n) : Mat n :=
  fun i k => ∑ a, ∑ b, Z a b * realignedProjector A C d (i, a) (k, b)

noncomputable def QuantumGraphComponentCount.offDiagonal {n : ℕ} (A : Mat n) : Mat n :=
  fun i j => if i = j then 0 else A i j

/-- Equation (5) of Spitzer and Nechita, applied to every matrix input. -/
def QuantumGraphComponentCount.HasComponents {n : ℕ} (G : Mat n → Mat n) (k : ℕ) : Prop :=
  ∃ P : Fin k → Mat n,
    (∀ s, IsStarProjection (P s) ∧ P s ≠ 0) ∧
    (∑ s, P s) = 1 ∧
    ∀ s t, s ≠ t → ∀ Z, P s * G (P t * Z) = 0

/-- The simple graph of nonzero two-vertex blocks. -/
def QuantumGraphComponentCount.underlyingGraph {n : ℕ} (A C : Mat n) : SimpleGraph (Fin n) where
  Adj i j := i ≠ j ∧ (A i j ≠ 0 ∨ A j i ≠ 0 ∨ C i j ≠ 0 ∨ C j i ≠ 0)
  symm := ⟨by
    intro i j h
    exact ⟨h.1.symm, by tauto⟩⟩
  loopless := ⟨by intro i; simp⟩

/-- An entire graph component consisting of a strange edge with two loopless vertices. -/
def QuantumGraphComponentCount.IsLoopFreeStrangeComponent {n : ℕ}
    (A C : Mat n) (d : Fin n → ℂ) (Q : (underlyingGraph A C).ConnectedComponent) : Prop :=
  ∃ i j : Fin n, i ≠ j ∧ Q.supp = {i, j} ∧
    (underlyingGraph A C).Adj i j ∧ A i j = (1 / 2 : ℂ) ∧ d i = 0 ∧ d j = 0

noncomputable def QuantumGraphComponentCount.graphComponentCount {n : ℕ}
    (A C : Mat n) : ℕ := by
  classical
  exact Fintype.card (underlyingGraph A C).ConnectedComponent

noncomputable def QuantumGraphComponentCount.loopFreeStrangeComponentCount {n : ℕ}
    (A C : Mat n) (d : Fin n → ℂ) : ℕ := by
  classical
  exact Fintype.card {Q : (underlyingGraph A C).ConnectedComponent //
    IsLoopFreeStrangeComponent A C d Q}

/-- The formula for the greatest attainable number of quantum components. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (A C : Mat n) (d : Fin n → ℂ),
    (∀ i, A i i = d i) → (∀ i, C i i = d i) →
    (realignedProjector A C d).IsHermitian →
    realignedProjector A C d * realignedProjector A C d = realignedProjector A C d →
    (offDiagonal A).IsHermitian →
    IsGreatest {k | HasComponents (adjacency A C d) k}
      (graphComponentCount A C + loopFreeStrangeComponentCount A C d)
