# GAP, lean-plasma-mhd

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: Magnetic helicity conservation and survival in the weak ideal limit: helicity passes to weak limits of ideal MHD solutions as resistivity vanishes. Source: Woltjer, A theorem on force-free magnetic fields, Proceedings of the National Academy of Sciences 44 (1958); Taylor, Relaxation of toroidal plasma and generation of reverse magnetic fields, Physical Review Letters 33 (1974). Status: stated in Lean as a recorded schema form, TaylorHelicityStatement, with `WeakLimitHelicity` as a parameter, not proved. Bench task: lean-taylor-helicity.
- G2: Taylor relaxation: a turbulent plasma relaxes to the force-free state that minimizes magnetic energy at fixed helicity. Source: Taylor, Relaxation and magnetic reconnection in plasmas, Reviews of Modern Physics 58 (1986). Status: not proved here. Only the recorded algebra of the relaxed state is proved in this file, as `taylor_energy_identity`, under the named hypotheses a = lam * b and lam ≠ 0.
- G3: MHD equilibria: existence and structure of magnetohydrostatic equilibria, the Grad-Shafranov equation for axisymmetric equilibria. Source: Grad and Rubin, Hydromagnetic equilibria and force-free fields, Proceedings of the Second United Nations International Conference on the Peaceful Uses of Atomic Energy 31 (1958); Shafranov, Plasma equilibrium in a magnetic field, Reviews of Plasma Physics 2 (1966). Status: stated in Lean as a recorded schema form, MHDEquilibriumStatement, with `MHDEquilibrium` as a parameter, not proved.
- G4: Dynamo onset: the kinematic dynamo problem in a sphere, the critical magnetic Reynolds number for onset. Source: open as a single named theorem. Status: stated in Lean as a recorded schema form, DynamoOnsetStatement, with `DynamoOnset` as a parameter, not proved. Bench task: spherical-dynamo-onset.
- G5: Stellarator coil reconstruction: a coil set that produces a prescribed stellarator boundary. Source: open. Status: not built here. No coil geometry or boundary representation is defined in this file. Bench task: stellarator-coil-reconstruction.
- G6: The fast magnetic reconnection rate: what sets the normalized rate of fast reconnection. Source: open. Status: not built here. No reconnection layer or current sheet model is defined in this file. Commons id: PC-000052. The onset form is PC-000774.
- G7: The field layer in Lean: vector fields on domains, the curl operator on Sobolev fields, and helicity as an integral, in the form the weak limit statement needs. Source: open in Lean. The floor library lean-geometry-pde holds the Sobolev suite and is named as background. The recorded class of this file is real algebra on components. The field layer is not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: helicity additivity and scaling, the force-free helicity identity, the Taylor state energy identity under its named hypotheses, magnetic energy nonnegativity and scaling, Alfven speed positivity and square law, and plasma beta positivity.
- It states the Taylor helicity class, the MHD equilibrium class, and the dynamo onset class as recorded schema forms. It does not prove them.
- It does not prove helicity conservation for MHD solutions, and it does not build the Sobolev field layer the weak limit needs.
- It does not rebuild any Physlib field. Physlib holds no plasma file.
