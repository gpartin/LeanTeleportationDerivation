# Teleportation algebra from cubical Bell readouts

[Five-stage plan](STAGES.md) · [Main theorems](LeanTeleportationDerivation.lean) · [Review](REVIEW.md)

Given a spin column and an alternating pair read from a single freely evolving
V3.7 launch, the four Bell coefficients determine four possible receiver
columns. One of four cubical rotations restores the input up to a common
scalar. The sender can specify the rotation with two bits. Until the label
is available, the summed receiver matrix is the same for every unit input.

## What Lean proves

* `teleportation` applies the actual output word to both the analyzer and
  the shared pair. For every positive update interval, two unequal shell
  energies and a corner seed with zeroth entry one, the word is nonzero.
  Every complex input has an exact expansion, each branch has one quarter
  of the input weight, and every corrected column reconstructs the input.
* `native_channel` extends the result to an arbitrary finite reference.
  Before correction the joint matrix factors. After correction even
  off-diagonal reference entries are recovered. Two alternating resources
  give the entanglement-swapping identity on the surviving indices.
* `example_launch` gives explicit momenta for each positive scale.
* [Messages](LeanTeleportationDerivation/Messages.lean) proves that a
  deterministic label-only scheme in this protocol needs four possible
  messages to recover even the complex line for every nonzero input.
* [Converse](LeanTeleportationDerivation/Converse.lean) tests an arbitrary
  pair. A nonzero analyzer scale gives an injective idle contraction exactly
  for nonzero determinant. Injectivity alone does not guarantee the
  quarter weights or the cubical correction table.

## Interpretation

The protocol follows the mathematical idea of [Bennett et al. (1993)](https://doi.org/10.1103/PhysRevLett.70.1895).
The analysis basis is constructed by rotating one index of the normalized
record, with label order identity, axis 0, axis 1, axis 2. The resource
and analyzer may have different phases. The matching convention leaves
a factor of −1/2 in every corrected column. Its magnitude is the branch
normalization and its sign is common to all inputs.

V3.7 provides the launch, history and alternating readout through the
[accepted Bell source](https://github.com/gpartin/LeanBellDerivation/tree/cbc5b2f421c5ef5e0031e671ea9608c8883d2705).
The later algebra works for any balanced alternating pair. The joint input,
Bell projection, classical label and controlled rotation are protocol
operations on coefficients. The proof does not derive an apparatus,
a sampled outcome, a physical transmission channel or a new evolution law.

## Reproduce

Use the pinned Lean 4.36.0 toolchain. Run `lake build` and
`python -X utf8 verify.py`. The verifier builds the source, checks the
axioms of every declaration in all nine modules and checks selected
transitive dependencies, including the V3.7 site variation.
Dependency revisions are fixed in [lake-manifest.json](lake-manifest.json).
LeanPool is downstream. No simulation or numerical tolerance is used.

MIT. G. D. Partin directed the project. AI assistants wrote the Lean
formalization and port. See [tool notices](THIRD_PARTY_NOTICES.md).

## Research paper

[Teleportation algebra from a native cubical Bell readout](paper/C19_Teleportation.pdf) ([editable LaTeX source](paper/C19_Teleportation.tex)). The manuscript is licensed under CC BY-NC-ND 4.0; the Lean software retains its existing license.

Published manuscript and citation: [DOI 10.5281/zenodo.25642145](https://doi.org/10.5281/zenodo.25642145).

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
