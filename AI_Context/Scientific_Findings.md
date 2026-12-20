# Scientific findings
Handover 2026-12-17. Numbers below are reported in earlier discussions, not independently recomputed. Verify against actual analysis outputs before publication.

## 6.1 Ramp-up
- Original Model exhibits an overly rapid initial rise of both turbopump shaft speeds; slip flow without shaft rotation and overly efficient early turbine behaviour were discussed. An empirical speed-dependent turbine efficiency/power correction was introduced for both turbopumps.
- Assessment is restricted to ramp-up. Do not claim improved agreement at higher speeds where the correction cannot affect power. Exact ramp-up RMSE reduction must be retrieved from the data, not inferred here.

## 6.2 Post-ramp-up
- Across eight experimental runs, auxiliary velocity-triangle investigation over 5–15 s indicated median relative inlet Mach number and inlet flow angle changes below 5%, despite a median turbine inlet temperature increase of approximately 47%. The Original Model already includes aerodynamic off-design effects. The investigated changes were not prioritised for further study; rotor-loss influence cannot be excluded.
- Spin-start nitrogen: a prior investigation considered 65 bar and nozzle area ratio 2.4; condensation was considered unlikely under the assumptions. Do not generalise to every transient or confuse this ratio with the default stator loss-curve ratio 2.21.
- Transient tip clearance is a plausible contributor. Actual rotor/casing temperatures, deformation and transient clearance remain insufficiently known. Earlier parametric estimates were illustrative, not measurements; do not treat them as established LUMEN losses.
- Oil-jet lubricated bearings: lubricant accumulation/churning, viscosity and temperature-dependent mechanical losses are hypotheses. Literature on other machines supports plausibility, not the magnitude or timescale in LUMEN. Partial admission is another candidate, not quantified here.
- Reduced-order thermal model: early temperature difference was small despite a substantial power residual; required correction energy exceeded calculated storage budget by factors roughly 2.4–12.6 across eight runs. Seven calibration runs and one holdout per turbine were used; reported mean relative RMSE reductions on calibration runs were 7.2% OTP and 4.6% FTP. These are thermal-model results, not final empirical correction results. Under the assumed thermal model heat absorption alone cannot explain the full overprediction.
- Turbine power residual = original simulated turbine power minus experimentally inferred required power (from pump model matched to measured outlet pressure). A relationship with turbine inlet temperature was investigated; fuel turbine inlet temperature used as proxy for oxidizer side due to similar tubing. A linear temperature-dependent correction selected; PT1/PT2 and nonlinear approaches tested but did not improve results sufficiently in the reported investigation. This is empirical, not a causal identification.
- Post-ramp-up shaft speed assessment: FTP Run 8 behaves differently and contributes to broad underprediction band; Run 5 contributes to remaining overprediction late in the normalised window. Inspect individual-run figure before making quantitative claims. Do not include ramp-up in this assessment.

## 6.3 Cooling channel outlet temperature
Reported initial underprediction followed by overprediction; lowering initial wall-node temperature was investigated as an improvement. Methane prechill approximately 250 K at 10 bar before ignition was discussed. Verify actual boundary conditions and integrated-vs-subsystem behaviour.

## 6.4 Piping thermal capacity
Nozzle outlet to turbine inlet piping affects methane temperature during start-up. Prior discussions indicate an initialisation trade-off and possible overprediction of thermal inertia. Do not infer a final calibrated parameter or validation result from this summary.
