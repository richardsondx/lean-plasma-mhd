# lean-plasma-mhd

[![Lean](https://github.com/richardsondx/lean-plasma-mhd/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-plasma-mhd/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Plasma physics and magnetohydrodynamics in Lean. The library builds the recorded problem-level layer of plasma MHD: magnetic helicity is recorded as the product a * b of a vector potential component and a field component, magnetic energy is recorded as b^2 / 2, the Alfven speed is recorded as b / sqrt (rho), and plasma beta is recorded as 2 * p / b^2. It proves helicity additivity and scaling, the force-free helicity identity, the Taylor state energy identity, magnetic energy nonnegativity and scaling, the Alfven speed positivity and square law, and plasma beta positivity. It states the Taylor helicity bench class, the MHD equilibrium class, and the dynamo onset class as recorded schema forms with named parameters. No conservation law, equilibrium, or dynamo result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: helicity algebra, the Taylor state identity, Alfven speed facts, and plasma beta facts, with the field layer as recorded schema forms. The floor library lean-geometry-pde holds the Sobolev suite this field needs at field level and is named as background in GAP.md. Physlib holds zero files on plasma and MHD. This pilot builds the missing problem-level layer only, which Physlib does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds zero files on plasma, helicity, magnetohydrodynamics, MHD, a stellarator, a dynamo, reconnection, Alfven waves, and Woltjer states. Its Taylor hits are Taylor series and Taylor estimates in gauge theory, pendulum, and spacetime algebra files. None of them is Taylor relaxation of a plasma. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: plasma 0 files in Physlib, 0 in Mathlib. Helicity 0 and 0. Magnetohydrodynamic 0 and 0. MHD 0 and 0. Stellarator 0 and 0. Dynamo 0 and 0. Reconnection 0 and 0. Alfven 0 and 0. Woltjer 0 and 0. Taylor 7 and 43, and every hit is a Taylor series, a Taylor estimate, or a Taylor polynomial. No Physlib or Mathlib file holds a plasma, a helicity invariant, or an MHD equilibrium.

## What Lean has checked

Ten named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `helicity_add_left` in [lean/PlasmaMhd.lean](lean/PlasmaMhd.lean): the helicity of a sum of two potential components against one field component is the sum of the two helicities.
- `helicity_scale` in [lean/PlasmaMhd.lean](lean/PlasmaMhd.lean): the helicity of a scaled potential component is the scaled helicity.
- `helicity_zero_field` in [lean/PlasmaMhd.lean](lean/PlasmaMhd.lean): the helicity of a zero field component is zero.
- `forceFree_helicity` in [lean/PlasmaMhd.lean](lean/PlasmaMhd.lean): in a recorded force-free state the helicity is lam * b^2. The force-free relation a = lam * b is a hypothesis of the theorem.
- `taylor_energy_identity` in [lean/PlasmaMhd.lean](lean/PlasmaMhd.lean): in a recorded force-free state the magnetic energy is the helicity divided by 2 * lam. The force-free relation a = lam * b and the nonvanishing of lam are hypotheses of the theorem.
- `magneticEnergy_nonneg` in [lean/PlasmaMhd.lean](lean/PlasmaMhd.lean): magnetic energy is nonnegative.
- `magneticEnergy_scale` in [lean/PlasmaMhd.lean](lean/PlasmaMhd.lean): magnetic energy scales with the square of the field scale factor.
- `alfvenSpeed_pos` in [lean/PlasmaMhd.lean](lean/PlasmaMhd.lean): the Alfven speed at positive field value and positive density is positive. Both positivity facts are hypotheses of the theorem.
- `alfvenSpeed_sq` in [lean/PlasmaMhd.lean](lean/PlasmaMhd.lean): the square of the Alfven speed is b^2 / rho. The positivity of rho is a hypothesis of the theorem.
- `plasmaBeta_pos` in [lean/PlasmaMhd.lean](lean/PlasmaMhd.lean): plasma beta at positive pressure and nonzero field is positive. The positivity of p and the nonvanishing of b are hypotheses of the theorem.

Three statements sit in the same file, stated and not proved:

- `TaylorHelicityStatement`: a recorded schema form of the Taylor helicity bench class, bench task lean-taylor-helicity, Woltjer 1958 and Taylor 1974 for the area. `WeakLimitHelicity` is a parameter that marks a helicity value as one that survives the weak ideal limit. The schema says a nonzero helicity value survives.
- `MHDEquilibriumStatement`: a recorded schema form of the MHD equilibrium class, Grad and Rubin 1958 and Shafranov 1966 for the area. `MHDEquilibrium` is a parameter that marks a pressure and field pair as an equilibrium pair. The schema says an equilibrium pair with positive pressure exists.
- `DynamoOnsetStatement`: a recorded schema form of the dynamo onset class, bench task spherical-dynamo-onset. `DynamoOnset` is a parameter that marks a magnetic Reynolds number as an onset value. The schema says an onset value exists and is positive.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded helicity class: additivity, scaling, the zero field case, and the force-free identity.
- The Taylor state energy identity under its named hypotheses.
- Magnetic energy facts: nonnegativity and square scaling.
- The Alfven speed class: positivity and the square law.
- The plasma beta positivity fact.
- Recorded schema forms, in Lean, of the Taylor helicity bench class, the MHD equilibrium class, and the dynamo onset class.

## What this project does not claim

- It does not prove helicity conservation for MHD solutions. The weak ideal limit is a GAP item.
- It does not prove Taylor relaxation. Only the recorded algebra of the relaxed state is proved here.
- It does not build the field layer. No vector field, curl operator, or helicity integral is built here.
- It does not solve the reconnection rate problem and it does not build a stellarator coil model.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build PlasmaMhd
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/PlasmaMhd.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files on plasma, helicity, magnetohydrodynamics, a stellarator, a dynamo, reconnection, Alfven waves, and Woltjer states, and its Taylor hits are Taylor series and estimates. Mathlib holds Taylor polynomials and series and no plasma physics. The floor library lean-geometry-pde holds the Sobolev suite this field needs at field level. This project builds the recorded problem-level class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-y1.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-plasma-mhd,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-plasma-mhd: Plasma physics and magnetohydrodynamics in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-plasma-mhd}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
