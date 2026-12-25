# Teleportation proof plan v1.0.0

The input is an arbitrary complex spin column. The shared resource is a
normalized alternating coefficient table from a single V3.7 history.
All operations after extraction are finite algebra on readouts.

## Discovery and dependency choices

Use LeanBellDerivation cbc5b2f421c5ef5e0031e671ea9608c8883d2705
and its exact C19Core 256162ba4119650411258c4776638458ad21a481.
These match the Bell source accepted in LeanPool. Keep the two complex
three-component fields, C19 stencil, natural units and two-layer update
unchanged. Use the existing unequal-shell launch on the lattice with
positive step. No continuum limit, detector model or new field equation.

1. **Resource and turns.** Apply C19Bell.CommonTurn.native_word,
   C19Bell.Origin.after_iff and C19Bell.OneWord.normalized. Retain the phase.
   Use C19Bell.CommonTurn.components to turn one index by each cubical
   half-turn. Check that zero resource amplitude cannot be normalized.
2. **Bell resolution.** Prove orthogonality and completeness for the four
   resulting two-index arrays. Expand arbitrary pair data and prove Parseval.
3. **Three-spin expansion.** Contract the first two indices against the
   conjugated basis. Rebuild the original array and calculate all four
   remaining columns without assuming the correction table.
4. **Recovery.** Derive the inverse for arbitrary input including complex
   phase, check that different labels require distinct corrections and
   account for the classical message.
5. **Weights and privacy.** Prove quarter weights, input independence of
   the unlabelled receiver, and recovery of all coherences. Test the same
   maps with an external reference. Connect the conclusions to one
   freely evolving history and include a nonvacuity witness.

## Release tests

Exact Lean kernel checks on 4.36.0. No sampling, seed or tolerances.
Audit dependencies and theorem types, phase conventions, normalization,
zero cases, nonvacuity and the assumptions behind the protocol. Repeat
after repairs. Check the pinned downstream port with C19Workspace.

The Bell readout already has the alternating ray without the interaction
control (C19Bell.Origin.verdict). Do not attribute its creation to nonlinear
evolution. A mathematical Bell projection, an available classical label
and application of the correction are protocol operations. No outcome
selection, physical communication, transport of matter or arbitrary
laboratory implementation is inferred.
