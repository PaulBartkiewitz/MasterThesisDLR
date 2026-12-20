# Modelling decisions

## Ramp-up correction
Use separate empirically identified speed-dependent correction characteristics for OTP and FTP. Manual iterative identification was discussed; a revised calibration method was planned. Do not assert it was completed. Distinguish turbine correction from pump calibration and do not infer uniquely identifiable physical loss coefficients from shaft-speed discrepancies alone. Figure name: Turbine_power_factors (verify extension).

## Post-ramp-up correction
Linear temperature-dependent turbine power correction selected after investigating aerodynamic similarity, clearance, mechanical losses and thermal absorption. PT1/PT2 and nonlinear alternatives were examined. Keep empirical correction distinct from detailed physical heat transfer. Avoid double-counting losses already present in Original Model. Detailed reduced-order thermal model belongs in appendix, not main chapter. Keep energetic feasibility and calibration/holdout distinction.

## Thermal model foundations
Fundamentals should cover Newton cooling, thermal conductance, heat capacity, transient solid energy balance and lumped capacitance assumptions. Detailed mass-flow-dependent conductance, equilibrium temperature, correction and feasibility assessment belong in appendix. Check existing material first to avoid duplicate equations.

## Other models
Initial chamber wall-node temperatures and piping thermal capacity affect temperature predictions; assess subsystem and integrated results separately. Investigate transient radial clearance only with defensible rotor/casing thermal-mechanical information; earlier estimates had different assumptions and must not be merged as a single verified geometry.

## Sensitivity
Earlier experiment settings included turbine inlet pressure ±10%, mass flow ±10%, inlet temperature ±25 K, 3 s wait, steady window 25–30 s and later a 5 s freeze time. These may refer to different versions; check experiment definition. Outputs included pump outlet pressure and pump power.
