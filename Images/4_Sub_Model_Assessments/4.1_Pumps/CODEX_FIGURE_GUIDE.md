# LUMEN – Pump submodel thesis figure guide

Current export destination: `G:\Meine Ablage\Arbeit\Uni\Semester\Master\Masterarbeit\03 - Overleaf\02 - Local Latex Files\Masterarbeit DLR\Images\4_Sub_Model_Assessments\4.1_Pumps`

Use the accompanying `figure_layout_manifest.json` as the authoritative allowlist. Only entries with `status: verified` are current; stale and rejected exports must not be inserted.

## LaTeX integration

Thesis text width: **160 mm** (provisional; verify before final insertion).
Check the real thesis log with `\typeout{THESIS TEXT WIDTH: \the\textwidth}`; set `TEXT_WIDTH_TEX_PT` in `thesis_plot_settings.py` and regenerate if it differs.

Use the exact inclusion dimensions below. Inside a correctly sized minipage/subfigure, use `width=\linewidth` instead. Do not trim, crop, double-scale or constrain height. Figures in the same alignment group have identical native canvas size and axes positions. Place the oxidizer and fuel figures beside one another when useful.

| Figure | Width | Dataset | Alignment group |
|---|---:|---|---|
| `oxidizer_pump_outlet_pressure_normalized__w48pct_76p8mm.pdf` | 0.48 × text width | normalized | pump_pressure_normalized |
| `fuel_pump_outlet_pressure_normalized__w48pct_76p8mm.pdf` | 0.48 × text width | normalized | pump_pressure_normalized |

Example insertions (adjust the folder prefix to the thesis root):

```latex
\includegraphics[width=0.48\textwidth]{Images/4_Sub_Model_Assessments/4.1_Pumps/oxidizer_pump_outlet_pressure_normalized__w48pct_76p8mm.pdf}
\includegraphics[width=0.48\textwidth]{Images/4_Sub_Model_Assessments/4.1_Pumps/fuel_pump_outlet_pressure_normalized__w48pct_76p8mm.pdf}
```

## Scientific interpretation

The upper panel uses the existing selected run aliases (solid measurement, dashed simulation); the lower panel is the signed relative-error minimum–maximum envelope and arithmetic mean across all valid runs on the existing shared time grid. This is not a sensor-uncertainty or confidence band. Relative-error limits are display-only; report possible clipped extremes, and do not infer that all errors lie inside the shown limits. The study assesses only pumps with prescribed inlet conditions and shaft speeds, not turbine dynamics.

Embedded Latin Modern text and mathematics. Axis labels 12 TeX pt, ticks 10 TeX pt, legends 10 TeX pt at the specified insertion width.

Check the compiled thesis page for alignment and readability. If working in the thesis repository, add a reference to this guide in its existing AGENTS.md without replacing other instructions.
