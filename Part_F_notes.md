# Part F notes: Eccentric cylinders (content checklist, not report text)

Notes to write Part F from. Everything below is a point to make, a number to use or a source to check, not a sentence to copy. Write the report text yourself.

---

## 1. What the assignment asks (Part F, 2 points)

**Background**
- Stokes equation is linear and its solutions are reversible (lecture notes, properties of Stokes flow).
- G.I. Taylor's demo: dye blob between concentric cylinders, stirred by turning the inner cylinder, unmixed by turning it back.
- Quantitative linearity test: a linear system satisfies F(−Ω1) = −F(Ω1).

**Simulations (prescribed)**
- Inner cylinder axis at (e, 0), e = 0.2; rotates about its own axis. μ = 0.1, ρ = 1, R1 = 0.5, R2 = 1, element size 0.05, quadratic elements.
- Steady: NS Ω1 = +10, NS Ω1 = −10, Stokes Ω1 = +10.
- Time-dependent: NS Ω1(t) = 10 sin(2πt), Crank-Nicolson, dt = 0.05, end time 2.
- Record Fx, Fy, T in all runs.

**F1 (1 pt): Is the flow linear and reversible?**
- Report Fx, Fy; show streamlines of the three steady runs.
- Must address:
  - does F(−Ω1) = −F(Ω1) hold for each model;
  - why symmetry requires Fx = 0 for Stokes but not for NS;
  - what reversibility means here and how it shows in the streamlines.

**F2 (1 pt): How does the non-linearity show up in the time-dependent forces?**
- Plot Fx and Fy against Ω1(t) for the last period.
- Must address:
  - shape of the two curves; frequency of Fx and Fy compared to Ω1(t);
  - why the two curves differ, and how they differ from the Part E loops;
  - what the curves would look like for Stokes (no simulation).

---

## 2. Setup actually used

- Domain: outer circle centre (0,0) r = 1 (tag `outer`), subtracted circle centre (0.2,0) r = 0.5 (tag `inner`).
- BCs: Wall (no-slip) on `outer`; Inflow on `inner` with velocity
  - steady: `-10 x_1 $_i0 + 10 (x_0 - 0.2) $_i1` (sign flipped for Ω = −10)
  - time-dependent: `-10 sin(6.283185307 t) x_1 $_i0 + 10 sin(6.283185307 t) (x_0 - 0.2) $_i1`
- Integrals over boundary `inner` (n points out of the fluid, so these are the force/torque to APPLY):
  - Fx: `ns.σ_0j n_j`, Fy: `ns.σ_1j n_j`
  - T about the cylinder's own axis (0.2, 0): `(x_0 - 0.2) ns.σ_1j n_j - x_1 ns.σ_0j n_j`
- Re_d = ρ Ω1 R1 d / μ = 1·10·0.5·0.5/0.1 = 25 (below Taylor threshold 68; 2D anyway).
- Run names: `F1 NS Omega+10 mu0.1 e0.2 steady`, `F1 NS Omega-10 mu0.1 e0.2 steady`, `F1 Stokes Omega+10 mu0.1 e0.2 steady`, `F2 NS Omega10sin(2pi t) mu0.1 e0.2 CN`. Links are in README.md (add the parameters next to each for Appendix B).
- F2 data exported with `Webnutils-data-csv.js` (credit its author in Appendix A).

---

## 3. Data

**F1 steady results**

| Run | Fx | Fy | T |
|---|---|---|---|
| NS, Ω1 = +10 | −1.9485 | −5.5283 | 4.6743 |
| NS, Ω1 = −10 | −1.9492 | +5.5248 | −4.6739 |
| Stokes, Ω1 = +10 | 0.0004 | −5.4497 | 4.6735 |

Derived points:
- NS: −F(+10) = (+1.95, +5.53) but F(−10) = (−1.95, +5.52) → test fails, only through Fx.
- Fx keeps its sign under Ω → −Ω (even); Fy and T flip (odd).
- Stokes Fx ≈ 0 (< 0.01 % of |Fy|) → numerical zero.
- Stokes Ω = −10 was NOT simulated (not prescribed); by linearity F = (0, +5.45). Say so explicitly.
- NS vs Stokes: Fy differs 1.4 %, T 0.02 % → inertia mainly adds Fx.
- ±Ω NS mismatch ≈ 0.05 % → mesh not exactly mirror-symmetric (numerical).
- Concentric reference (Part A, μΩ = 1): T = 4π/3 ≈ 4.19; eccentric T is higher (steeper gradients in the narrow gap).

**F2 time-dependent results (last period t = 1–2)**

Check values (recompute these in your own script and quote yours):

| | mean | 1× amplitude | 2× amplitude |
|---|---|---|---|
| Fx | −0.185 | 0.001 | 0.477 |
| Fy | −0.003 | 3.522 | 0.002 |
| T | −0.001 | 7.979 | 0.002 |

- Fx range last period: −0.654 … +0.283. Fy range: −3.50 … +3.50.
- Quasi-steady expectation from F1 (Fx ∝ Ω², Fy ∝ Ω): Fx mean −0.97, Fx 2× amplitude 0.97, Fy amplitude 5.53.
  → simulated ≈ 20 % (Fx mean), 50 % (Fx 2× amp), 64 % (Fy amp).
- Fy lags its quasi-steady response by ≈ 79° (≈ 0.22 time units). Fx 2× oscillation lags ≈ 0.17 time units.
- T leads Ω1 by ≈ 32°, amplitude 7.98 vs steady 4.67 (wall also accelerates the fluid; same as Part E).
- Periodicity: Fx repeats within 0.003 between t = 1–1.5 and 1.5–2; first period differs (Fy up to 3.4) → start-up transient → use last period only.
- Normalised (by signed steady values at Ω = +10): Fx/Fx,s from ≈ −0.15 to 0.34, self-crossing at Ω1 = 0 at ≈ 0.22; Fy/Fy,s loop to ≈ ±0.63.

**Figures available**
- `Streamline figures for F1/` (3 JPGs)
- `Figures for F2/F2_main_forces.(png|pdf)` and `F2_timeseries.(png|pdf)`

---

## 4. Content to cover

**F1**
1. Setup + Re = 25 + how F and T are computed (applied force, torque about own axis).
2. Table of Fx, Fy, T.
3. Linearity test per model (numbers above). NS fails through Fx only.
4. Symmetry argument:
   - mirror y → −y: geometry unchanged, Ω → −Ω;
   - under the mirror Fx unchanged, Fy flips → F(−Ω) = (Fx(Ω), −Fy(Ω)) for BOTH models;
   - Stokes also linear → F(−Ω) = −F(Ω) → Fx = −Fx → Fx = 0;
   - NS: no linearity; Fx from ρ(v·∇)v ∝ Ω² → even in Ω, allowed ≠ 0.
5. Inertia changes Fy and T very little; its main effect is the new Fx (link to Part C: torque same for both models, pressure not).
6. Numerical-accuracy remarks (Stokes Fx 4e-4, ±Ω 0.05 %).
7. Reversibility:
   - Stokes: v(−Ω) = −v(Ω); reversing the wall reverses all velocities instantly; particles retrace paths (Taylor demo); streamlines = same curves, arrows reversed; pattern symmetric top/bottom.
   - NS: −Ω pattern is the mirror image of +Ω, not the same curves reversed → not reversible.
   - Check own streamline figures: at Re = 25 the skew may be subtle; if so, say so and rely on Fx.
   - Physical picture for Fy: fluid dragged into the converging narrow gap builds pressure on one side → force perpendicular to the line of centres (classic journal-bearing result for Stokes flow).

**F2**
1. Data used: last period only (transient in first; periodicity check). Normalisation.
2. Fx: 2× frequency, no 1× part, nonzero mean; vs Ω1: figure-eight, symmetric about Ω1 = 0, traversed twice per period; even becomes positive (impossible for quasi-steady −Ω²).
3. Fy: 1× frequency, reduced amplitude, lag; vs Ω1: open loop around y = x, traversed once per period.
4. Why Fx is 2×: ρ(v·∇)v ∝ v² ∝ sin²(2πt) = ½(1 − cos 4πt) → mean + double frequency.
5. Why Fy loops: linear response delayed by ρ∂v/∂t; P = 1 vs τ (from Part D, μ = 0.1) → flow cannot follow → reduced amplitude + lag.
6. Comparison with Part E: E torque loops = linear unsteady lag, odd, single frequency → same type as Fy. Fx has no counterpart in E's torque; closest is the pressure difference (∝ Ω0², Part C / E2).
7. Stokes prediction: no ∂t, linear → quasi-steady: Fy/Fy,s = Ω1/Ω0 (straight line, no loop), Fx = 0 at all times.

---

## 5. Literature / sources

- Course lecture notes: properties of the Stokes equation (linearity, reversibility, instantaneous response); Stokes' oscillating-plate problem and penetration depth (used in Part E).
- G.I. Taylor, *Low Reynolds Number Flow*, film, National Committee for Fluid Mechanics Films (NCFMF), 1967. Reviewed in J. Fluid Mech. 29(1), 204–207 (1967), doi:10.1017/S0022112067230725. Film + notes: https://web.mit.edu/hml/ncfmf.html — the dye un-mixing demo between concentric cylinders (reversibility).
- G.H. Wannier, "A contribution to the hydrodynamics of lubrication", Quart. Appl. Math. 8, 1–32 (1950) — exact Stokes solution for flow between eccentric rotating cylinders (journal bearing); background for the Stokes Fy and Fx = 0. Read before citing.
- O. Reynolds, "On the theory of lubrication…", Phil. Trans. R. Soc. Lond. 177, 157–234 (1886) — optional, origin of lubrication theory (pressure build-up in a converging gap).

---

## 6. Still to do

- [ ] Plot fixes: consistent colours between figures (Ω gray/black, Fx blue, Fy red), bigger arrows, square panels, references drawn behind data, full y-labels in time series, explain start marker + shading.
- [ ] Recompute F2 numbers (mean, amplitudes, lag) in own script; quote own values.
- [ ] Take τ (μ = 0.1) from Part D for the P/τ statement.
- [ ] Check streamline figures for visible NS asymmetry.
- [ ] Appendix B: label each link with model, Ω1, μ, e, steady or dt/end time/method.
- [ ] Appendix A: F2 script + credit for the export script.
- [ ] Part G: state AI use (explanations, setup help, result checks, one-line regex fix).
