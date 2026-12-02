import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-plasma-mhd, Tier 1 pilot

This library builds the recorded problem-level layer of
plasma physics and magnetohydrodynamics in Lean:
magnetic helicity algebra in a recorded parallel
component class, magnetic energy facts, the recorded
force-free (Taylor state) identity, Alfven speed facts,
and plasma beta facts. It states the Taylor helicity
bench class, the MHD equilibrium class, and the dynamo
onset class as recorded schema forms in the same file.

The proved layer is elementary real algebra. Magnetic
helicity is recorded as the product a * b of a vector
potential component a and a magnetic field component b
in the recorded parallel class. Magnetic energy is
recorded as b^2 / 2. A recorded force-free state has
a = lam * b, and this file proves the Taylor identity
for that class: the energy is the helicity divided by
2 * lam. The Alfven speed is recorded as
b / sqrt (rho), and this file proves its positivity and
its square law. Plasma beta is recorded as
2 * p / b^2, and this file proves its positivity.

The stated layer is the field layer. The Taylor
helicity class (bench task lean-taylor-helicity:
magnetic helicity in the weak ideal limit), the MHD
equilibrium class, and the dynamo onset class (bench
task spherical-dynamo-onset) are stated as recorded
schema forms with named parameters. Each one is
labelled a recorded schema form in its docstring. No
conservation law, equilibrium, or dynamo result of
that layer is proved here. That layer is the GAP step.

The floor library lean-geometry-pde holds the Sobolev
suite this field needs at field level. It is named as
background in GAP.md. It is not imported here. This
pilot is self-contained on Mathlib, like the other
pilots of the program.

Physlib holds zero files on plasma, helicity,
magnetohydrodynamics, MHD, a stellarator, a dynamo,
reconnection, Alfven waves, and Woltjer states. The
Taylor hits in Physlib are Taylor series and Taylor
estimates, in gauge theory, pendulum, and spacetime
algebra files. None of them is Taylor relaxation of a
plasma. Mathlib holds Taylor polynomials and series,
and no plasma physics. The audit is in the expansion
run workspace, file evidence/audit-y1.txt.

The OpenRSI problem classes this library records: the
bench task lean-taylor-helicity (magnetic helicity in
the weak ideal limit, a formal Lean bench task); the
bench tasks stellarator-coil-reconstruction and
spherical-dynamo-onset in the same field area; and the
plasma Commons field, 27 problems, with PC-000052
(fast magnetic reconnection rate), PC-000748 (fusion
confinement), PC-000763 (closed helical dynamo), and
PC-000774 (reconnection onset) as the named area ids.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the field classes. It does not prove them. GAP.md
names each gap.
-/

namespace PlasmaMhd

/-- The recorded magnetic helicity value in the
parallel component class: a * b, with vector potential
component a and magnetic field component b. -/
def helicity (a b : ℝ) : ℝ := a * b

/-- The recorded magnetic energy value: b^2 / 2. -/
noncomputable def magneticEnergy (b : ℝ) : ℝ := b ^ 2 / 2

/-- The recorded Alfven speed: b / sqrt (rho), with
field value b and density rho. -/
noncomputable def alfvenSpeed (b rho : ℝ) : ℝ :=
  b / Real.sqrt rho

/-- The recorded plasma beta: 2 * p / b^2, with
pressure p and field value b. -/
noncomputable def plasmaBeta (p b : ℝ) : ℝ := 2 * p / b ^ 2

/-- A recorded schema form of the Taylor helicity
bench class, bench task lean-taylor-helicity.
`WeakLimitHelicity` is a parameter: `WeakLimitHelicity
H` marks H as a magnetic helicity value that survives
the weak ideal limit, in the sense of Woltjer 1958 and
Taylor 1974. The schema says a nonzero helicity value
survives. The weak limit itself, over Sobolev fields
with vanishing resistivity, is not built here. That
layer is the GAP step. This file does not prove this
statement. -/
def TaylorHelicityStatement
    (WeakLimitHelicity : ℝ → Prop) : Prop :=
  ∃ H : ℝ, WeakLimitHelicity H ∧ H ≠ 0

/-- A recorded schema form of the MHD equilibrium
class. `MHDEquilibrium` is a parameter:
`MHDEquilibrium p b` marks the pressure value p and
the field value b as an MHD equilibrium pair, in the
sense of the Grad-Shafranov area. The schema says an
equilibrium pair with positive pressure exists. The
equilibrium equation layer itself is not built here.
That layer is the GAP step. This file does not prove
this statement. -/
def MHDEquilibriumStatement
    (MHDEquilibrium : ℝ → ℝ → Prop) : Prop :=
  ∃ p b : ℝ, MHDEquilibrium p b ∧ 0 < p

/-- A recorded schema form of the dynamo onset class,
bench task spherical-dynamo-onset. `DynamoOnset` is a
parameter: `DynamoOnset Rm` marks the magnetic
Reynolds number Rm as one at which a spherical dynamo
onset occurs. The schema says an onset value exists
and is positive. The dynamo layer itself, the
kinematic induction problem in a sphere, is not built
here. That layer is the GAP step. This file does not
prove this statement. -/
def DynamoOnsetStatement (DynamoOnset : ℝ → Prop) :
    Prop :=
  ∃ Rm : ℝ, DynamoOnset Rm ∧ 0 < Rm

/-- Helicity adds in the potential component: the
helicity of a sum of two potential components against
one field component is the sum of the two helicities. -/
theorem helicity_add_left (a1 a2 b : ℝ) :
    helicity (a1 + a2) b = helicity a1 b + helicity a2 b := by
  unfold helicity
  ring

/-- Helicity scales in the potential component: the
helicity of a scaled potential component is the scaled
helicity. -/
theorem helicity_scale (k a b : ℝ) :
    helicity (k * a) b = k * helicity a b := by
  unfold helicity
  ring

/-- The helicity of a zero field component is zero. -/
theorem helicity_zero_field (a : ℝ) :
    helicity a 0 = 0 := by
  unfold helicity
  ring

/-- The recorded force-free helicity identity: in a
recorded force-free state with a = lam * b, a named
hypothesis of the theorem, the helicity is
lam * b^2. -/
theorem forceFree_helicity {a b lam : ℝ} (h : a = lam * b) :
    helicity a b = lam * b ^ 2 := by
  unfold helicity
  rw [h]
  ring

/-- The recorded Taylor state energy identity: in a
recorded force-free state with a = lam * b and
lam ≠ 0, named hypotheses of the theorem, the magnetic
energy is the helicity divided by 2 * lam. This is the
recorded algebra of the Taylor relaxed state. The
relaxation theorem itself is a GAP item. -/
theorem taylor_energy_identity {a b lam : ℝ}
    (h : a = lam * b) (hlam : lam ≠ 0) :
    magneticEnergy b = helicity a b / (2 * lam) := by
  have h2 : (2 : ℝ) * lam ≠ 0 := mul_ne_zero (by norm_num) hlam
  unfold magneticEnergy helicity
  rw [h]
  field_simp

/-- Magnetic energy is nonnegative. -/
theorem magneticEnergy_nonneg (b : ℝ) :
    0 ≤ magneticEnergy b := by
  unfold magneticEnergy
  positivity

/-- Magnetic energy scales with the square of the
field scale factor. -/
theorem magneticEnergy_scale (k b : ℝ) :
    magneticEnergy (k * b) = k ^ 2 * magneticEnergy b := by
  unfold magneticEnergy
  ring

/-- The Alfven speed at positive field value and
positive density is positive. Both positivity facts
are hypotheses of the theorem. -/
theorem alfvenSpeed_pos {b rho : ℝ} (hb : 0 < b)
    (hrho : 0 < rho) : 0 < alfvenSpeed b rho :=
  div_pos hb (Real.sqrt_pos.mpr hrho)

/-- The square of the Alfven speed is b^2 / rho. The
density is positive, a hypothesis of the theorem. -/
theorem alfvenSpeed_sq {b rho : ℝ} (hrho : 0 < rho) :
    alfvenSpeed b rho ^ 2 = b ^ 2 / rho := by
  unfold alfvenSpeed
  rw [div_pow, Real.sq_sqrt hrho.le]

/-- Plasma beta at positive pressure and nonzero field
is positive. The positivity of p and the nonvanishing
of b are hypotheses of the theorem. -/
theorem plasmaBeta_pos {p b : ℝ} (hp : 0 < p) (hb : b ≠ 0) :
    0 < plasmaBeta p b := by
  unfold plasmaBeta
  positivity

end PlasmaMhd

#print axioms PlasmaMhd.helicity_add_left
#print axioms PlasmaMhd.helicity_scale
#print axioms PlasmaMhd.helicity_zero_field
#print axioms PlasmaMhd.forceFree_helicity
#print axioms PlasmaMhd.taylor_energy_identity
#print axioms PlasmaMhd.magneticEnergy_nonneg
#print axioms PlasmaMhd.magneticEnergy_scale
#print axioms PlasmaMhd.alfvenSpeed_pos
#print axioms PlasmaMhd.alfvenSpeed_sq
#print axioms PlasmaMhd.plasmaBeta_pos
