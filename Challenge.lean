module

public import Mathlib.Analysis.Convex.Hull
public import Mathlib.Analysis.Convex.StdSimplex
public import Mathlib.GroupTheory.Perm.Sign
public import Mathlib.LinearAlgebra.AffineSpace.Independent

@[expose] public section

namespace Mathoverflow19944

open Set

/-- Ambient points in `ℝ⁴`, containing the regular tetrahedron `stdSimplex ℝ (Fin 4)`. -/
abbrev Point := Fin 4 → ℝ

/-- A maximal 3-simplex represented by its 4-element vertex set. -/
abbrev Tetrahedron := Finset Point

open Classical in
/-- The tetrahedra fill `stdSimplex ℝ (Fin 4)` and meet along common faces. -/
def IsTriangulation (facets : Finset Tetrahedron) : Prop :=
  (∀ s ∈ facets, s.card = 4 ∧ AffineIndependent ℝ (fun x : s => x.val)) ∧
  (∀ s ∈ facets, ∀ t ∈ facets,
    convexHull ℝ (s : Set Point) ∩ convexHull ℝ (t : Set Point) =
      convexHull ℝ (↑(s ∩ t) : Set Point)) ∧
  (⋃ s ∈ facets, convexHull ℝ (s : Set Point)) = stdSimplex ℝ (Fin 4)

/-- A shelling orders the maximal simplices so that each new simplex meets the union of all
earlier simplices in a nonempty union of codimension-1 (cardinality-3) faces. -/
def IsShellable {α : Type*} [DecidableEq α] (facets : Finset (Finset α)) : Prop :=
  ∃ e : Fin facets.card ≃ facets,
    ∀ i j : Fin facets.card, i < j →
      ∃ k : Fin facets.card, k < j ∧
        ((e i).val ∩ (e j).val) ⊆ ((e k).val ∩ (e j).val) ∧
        ((e k).val ∩ (e j).val).card = 3

/-- The 3-element subsets (triangular faces) of a finite vertex set. -/
def faces3 {α : Type*} [DecidableEq α] (s : Finset α) : Finset (Finset α) :=
  s.powersetCard 3

/-- The mod-2 boundary of a finite family of 3-simplices: all 3-element sets contained in
exactly one member of `U`. -/
def mod2Boundary {α : Type*} [DecidableEq α] (U : Finset (Finset α)) : Finset (Finset α) :=
  (U.biUnion faces3).filter fun F => (U.filter fun s => F ⊆ s).card = 1

open Classical in
/-- Affirmative resolution of MathOverflow question 19944 (X.M. Du, 2010): there exists an
unshellable triangulation of the regular tetrahedron `stdSimplex ℝ (Fin 4)` invariant under the
tetrahedral rotation group `T₁₂ ≅ A₄` of even coordinate permutations. -/
theorem mathoverflow_19944 :
    ∃ facets : Finset Tetrahedron, IsTriangulation facets ∧
      (∀ g : Equiv.Perm (Fin 4), Equiv.Perm.sign g = 1 →
        ∀ s ∈ facets, s.image (fun x i => x (g.symm i)) ∈ facets) ∧
      ¬ IsShellable facets := by
  sorry

open Classical in
/-- Strong resolution of MathOverflow question 19944: `stdSimplex ℝ (Fin 4)` admits an explicit
`27`-vertex, `116`-facet `A₄`-invariant geometric triangulation with at most one boundary triangle
per facet and every opposite apex lying in another boundary triangle, hence `¬ IsShellable`. -/
theorem mathoverflow_19944_strong :
    ∃ facets : Finset Tetrahedron,
      IsTriangulation facets ∧
      facets.card = 116 ∧
      (facets.biUnion id).card = 27 ∧
      (∀ g : Equiv.Perm (Fin 4), Equiv.Perm.sign g = 1 →
        ∀ s ∈ facets, s.image (fun x i => x (g.symm i)) ∈ facets) ∧
      (∀ s ∈ facets, ((mod2Boundary facets).filter fun F => F ⊆ s).card ≤ 1) ∧
      (∀ s ∈ facets, ∀ F ∈ mod2Boundary facets, F ⊆ s →
        ∀ p ∈ s \ F, ∃ T₀ ∈ mod2Boundary facets, T₀ ≠ F ∧ p ∈ T₀) ∧
      ¬ IsShellable facets := by
  sorry

/-- Combinatorial strong non-shellability criterion: a finite pure 3-dimensional simplicial
pseudomanifold with nonempty mod-2 boundary, at most one boundary triangle per facet, and every
opposite apex in another boundary triangle is not shellable. -/
theorem not_isShellable_of_no_free_facet.{u} {α : Type u} [DecidableEq α]
    (facets : Finset (Finset α))
    (hcard4 : ∀ s ∈ facets, s.card = 4)
    (hdeg : ∀ F : Finset α, F.card = 3 → (facets.filter fun s => F ⊆ s).card ≤ 2)
    (hbdry : (mod2Boundary facets).Nonempty)
    (hle1 : ∀ s ∈ facets, ((mod2Boundary facets).filter fun F => F ⊆ s).card ≤ 1)
    (hapex : ∀ s ∈ facets, ∀ F ∈ mod2Boundary facets, F ⊆ s →
      ∀ p ∈ s \ F, ∃ T₀ ∈ mod2Boundary facets, T₀ ≠ F ∧ p ∈ T₀) :
    ¬ IsShellable facets := by
  sorry

end Mathoverflow19944

end
