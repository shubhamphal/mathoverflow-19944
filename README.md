# A Rotationally Invariant Unshellable Triangulation of a Regular Tetrahedron (MathOverflow 19944)

Unconditional Lean 4 affirmative resolution of
[MathOverflow question 19944](https://mathoverflow.net/questions/19944) (*"Is there any symmetric
unshellable triangulation of a tetrahedron?"*, posed by X.M. Du on March 31, 2010 and revised on
April 1, 2010), constructing an explicit $27$-vertex, $116$-facet geometric triangulation of a
regular tetrahedron that is invariant under its full orientation-preserving rotational symmetry
group $T_{12} \cong A_4$ and is strongly non-shellable, together with a standalone AMS LaTeX paper.

## Main Results

Realize the regular tetrahedron as $\Delta^3 = \mathrm{stdSimplex}\,\mathbb{R}\,(\mathrm{Fin}\,4)
\subset \mathbb{R}^4$, on which the alternating group $A_4 = \{g \in \mathfrak{S}_4 :
\mathrm{sgn}(g) = +1\}$ acts as the full $12$-element tetrahedral rotation group $T_{12}$ by
coordinate permutation $(g \cdot x)_i = x_{g^{-1}(i)}$. Whereas M. E. Rudin's 1958 unshellable
tetrahedron ($14$ vertices, $41$ facets) distinguishes a pair of opposite edges and has rotational
symmetry of order only $2$, we establish:

1. **`Mathoverflow19944.mathoverflow_19944_strong`**: $\Delta^3$ admits an explicit geometric
   triangulation (`IsTriangulation`) with $116$ tetrahedra and $27$ vertices in
   $\frac{1}{24}\mathbb{Z}^4 \cap \Delta^3$ ($f$-vector $(27, 166, 256, 116)$, boundary $f$-vector
   $(26, 72, 48)$, formed by $11$ $A_4$-orbits built around the chiral face-pinwheel orbit of
   $\frac{1}{24}(19, 1, 4, 0)$) that is invariant under $A_4$, contains at most one boundary
   triangle (`mod2Boundary`) in every facet with every opposite apex lying in another boundary
   triangle (zero free facets), and is not shellable (`¬ IsShellable`).
2. **`Mathoverflow19944.mathoverflow_19944`**: Direct affirmative answer to MathOverflow question
   19944, exhibiting a finite $A_4$-invariant unshellable geometric triangulation of $\Delta^3$.
   Whether an unshellable triangulation invariant under the full $24$-element achiral group
   $T_d \cong \mathfrak{S}_4$ exists remains open.
3. **`Mathoverflow19944.not_isShellable_of_no_free_facet`**: General purely combinatorial strong
   non-shellability theorem proving that any finite family of $4$-element sets with triangle degrees
   at most $2$, nonempty mod-$2$ boundary, at most one boundary triangle per facet, and every
   opposite apex in another boundary triangle is not shellable, via vertex-link cycle invariance
   across $1$-to-$3$, $2$-to-$2$, and $3$-to-$1$ bistellar shelling steps.

All theorems use strictly standard axioms `[propext, Classical.choice, Quot.sound]` (zero `sorry`,
zero custom axioms, zero `decide` tactic or `native_decide`, zero `maxHeartbeats` overrides; all
finite integer sign checks evaluate by pure kernel `rfl`) and $18$ fine-grained Mathlib imports.

## Repository Layout

- `Challenge.lean` — concise human-auditable statement module (91 lines).
- `Solution.lean` — re-exports `Mathoverflow19944` for mechanical verification by `lake comparator`.
- `Mathoverflow19944.lean` — complete self-contained Lean 4 formalization (4,973 lines).
- `paper/mathoverflow_19944.tex`, `paper/mathoverflow_19944.pdf` — standalone 11-page AMS LaTeX paper and compiled PDF.
- `comparator.json` — `lake comparator` verification specification (3 exported theorems).
- `formalization.yaml` — structured provenance, source alignment, and AI-assistance metadata.
- `LICENSE` — Apache License 2.0.

## Verification

```bash
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

Structured according to [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate)
for registration at [https://submit.palomar-registry.org/](https://submit.palomar-registry.org/).
