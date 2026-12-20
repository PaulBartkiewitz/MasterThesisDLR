# Analysis workflows

## EcosimPro
Earlier environment: EcosimPro 7.2.1, Toolkit_ESPSS_3.12.0; workspaces DLR_SAR_LUMEN / DL_SAR_LUMEN_TP; experiments transient_demo25 and sensitivity.exp. OTP/FTP data and report tables include pump power, boundary pressure/temperature/mass flow. RefData.s_in.signal[1] = TIME was used. Verify actual experiment syntax and version. Prior INIT resets involved RefData.FilePath[1], mflow=0, sh_in.n=0, factor_spin_start=1. These are historical settings, not blanket instructions.

## Data and assessment
- Use latest user-approved script as baseline; preserve existing functionality. Ramp-up assessment historical scripts main.py (Original Model), main(1).py (Improved Model); names may have changed. Verify input/output mappings.
- Truncate each run at the last continuous point with complete required experimental pressure and shaft-speed data; exclude later simulated points from validated plots/reports. Check missing data, units, time alignment, run IDs and normalisation.
- Compute relative errors with explicit denominator and zero handling; verify exact definition used in previous scripts. Use common time grid for ensemble comparisons and distinguish mean from min–max bands. Avoid silently extrapolating beyond valid experimental time.
- Produce original and normalised outputs where appropriate; preserve individual-run data, aggregate metrics and combined PDF of all figures. Separate ramp-up and post-ramp-up windows.

## Turbine velocity triangles
Earlier Python customtkinter GUI supports OTP/FTP plots, multi-run overlays, time gradient, original/normalised output, progress reporting. Stator loss curves A_e/A_t 1.13, 1.56, 2.21, 3.10; default 2.21 and only default curve included in results. Mark extrapolated zeta values. Plane 0 total at stator inlet f1; plane 2 rotor exit f2; verify static/total definitions and later revisions in source. Pressure plots in bar.

## Plot style
- RWTH styles; prior palettes include rwth_blue_muted, rwth_blue_accent and rwth_nordic_academic; latest requested default in relevant earlier model was rwth_blue_muted. For correction comparison plots specifically use oxidizer blue, fuel orange.
- Mean lines solid (no dotted Original Model mean); identify mean and band explicitly in legend. Avoid overlaps; legends centred below top line where requested, adjust y-limits appropriately. Show uncertainty in legends where relevant.
- Combined side-by-side panels titled Oxidizer Turbopump and Fuel Turbopump above panels, no a)/b) for recent assessment plots. Additional distinguishable colours for individual runs. Full RPM labels such as 20.000 rather than scientific notation, as requested.
- Earlier turbopump plots used 14.5×8.0 in comparisons/errors and 16×11 in individual overviews; these are historical preferences, not universal figure dimensions. Preserve latest script configuration.

## Build and verification
Run from project root: latexmk -pdf -interaction=nonstopmode -file-line-error main.tex. Check exit status and log; PDF existence alone does not establish a successful build. Do not delete source PDFs or experimental inputs. Git tracks source figures, excludes generated main.pdf and LaTeX auxiliary files. Never auto-commit or push.
