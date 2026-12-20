# LUMEN thesis figure integration guide for Codex

## Scope and mandatory typography

These instructions apply when selecting and integrating figures produced by the LUMEN integrated-model plotting script (`main.py`) into the master's thesis. The thesis uses pdfLaTeX, `scrbook` at 12 pt, `T1` encoding and `lmodern`. The figures are vector PDFs containing embedded Latin Modern Roman and Latin Modern mathematical fonts. Do not convert them to PNG/JPEG, edit the PDF text, replace their fonts, or re-create the plots in LaTeX. Preserve the scientific content, sign conventions, propellant colours, run labels, uncertainty bands, and existing figure references.

The target **printed** font sizes at the intended insertion width are:

| Element | Font size (LaTeX pt) |
| --- | ---: |
| Axis labels | 12 |
| Tick labels | 10 |
| Legends | 10 |
| Subplot titles | 12, bold |
| Annotations | 10 |

Do not change these font targets or reduce them to make a figure fit without the author's explicit approval. External LaTeX captions/subcaptions are governed by the thesis, not the fonts inside the PDF.

## 1. Check the actual thesis text width

The plotting script initially assumes `THESIS_TEXT_WIDTH_MM = 160.0`. This is a working assumption, **not a verified measurement of the master's thesis**. Verify the actual text width from the main thesis compilation log. If necessary, temporarily add the following just after `\begin{document}` and compile the actual main thesis document (not an independent test document):

```latex
\typeout{THESIS TEXT WIDTH: \the\textwidth}
```

The log gives TeX points (72.27 pt/in), not PDF points (72 bp/in). Convert using `width_mm = width_tex_pt * 25.4 / 72.27`. The script can instead accept the exact logged numeric value in `THESIS_TEXT_WIDTH_TEX_PT`; when non-`None`, it overrides the millimetre default. If the measured width differs materially from the width in the generated manifest, regenerate the PDFs with the measured width before integrating them. Do not silently compensate by changing the requested insertion fraction.

## 2. Choose the correct layout-specific PDF

The script exports the original and normalized datasets separately, with separate all-run and focused Run4/Run6 comparisons. Under each dataset's `graphics/` folder, there are the following variants. Under `graphics/focus_group/`, the same structure holds for focused figures.

| Layout directory | Intended insertion width | Example width at 160 mm text width |
| --- | --- | ---: |
| `full_width/` | `1.00\textwidth` | 160 mm |
| `half_width/` | `0.48\textwidth` | 76.8 mm |
| `third_width/` | `0.31\textwidth` | 49.6 mm |
| `overview_width/` | `0.72\textwidth` (chamber pressure only) | 115.2 mm |
| `default_width/` | Existing figure-specific width, commonly `0.95\textwidth` | Read filename/manifest |

The untagged legacy PDFs at the original paths remain for compatibility with the existing thesis. Prefer the tagged variants for new or edited LaTeX inclusions. Do not substitute an all-run plot for a focused plot, or an original-units plot for a normalized plot, without checking the surrounding thesis text.

Example filenames at the assumed 160 mm text width:

```text
fuel_injector_temperature__w100pct_160mm.pdf
fuel_injector_temperature__w048pct_76p8mm.pdf
fuel_injector_temperature__w031pct_49p6mm.pdf
chamber_pressure__w072pct_115p2mm.pdf
```

**Filename contract:** `__w048pct_76p8mm` means the intended printed width is 48% of the full thesis text width, or 76.8 mm for the current text-width setting. `p` represents the decimal point. The native PDF canvas is now generated at the intended printed width, with actual 12/10 pt native LaTeX text. Verify the manifest and PDF page dimensions; do not rescale to a different width. The width is the scaling-critical dimension; the expected printed height and native dimensions are recorded in the manifest instead of the filename so the name does not change just because the height or number of panels changes.

Do not remove or alter the size suffix when copying a PDF into the thesis `Images/` directory. A renamed file is not a new layout variant. Never use a full-width PDF in a half-width slot, or a half-width PDF in a third-width slot. Never use a height restriction, `scale=`, `resizebox`, clipping, or trimming that changes the intended printed scale. If there is not enough space, move the figure to a separate row/page or ask for a different generated layout. For an unusual required width, generate a matching layout rather than resizing the nearest PDF.

## 3. Use the existing thesis subfigure syntax

Keep the thesis's current subfigure/caption packages and conventions; do not introduce a second incompatible subfigure package just for these plots. Preserve existing labels and captions unless the user requests changes. The following examples use the existing `\subfigure` syntax and illustrative paths (use the actual copied paths in the thesis).

Single full-width figure:

```latex
\includegraphics[width=\textwidth]
  {Images/3_Baseline_Model_and_Methodology/3.3_Baseline_Model_Performance/full_width/chamber_pressure__w100pct_160mm.pdf}
```

Two focused half-width figures next to each other:

```latex
\begin{figure}[H]
    \centering
    \subfigure[Fuel injector temperature]{%
        \includegraphics[width=0.48\textwidth]
        {Images/3_Baseline_Model_and_Methodology/3.3_Baseline_Model_Performance/focus_group/half_width/fuel_injector_temperature__w048pct_76p8mm.pdf}%
        \label{fig:validation_fuel_injector_temperature}%
    }
    \hfill
    \subfigure[Oxidizer injector temperature]{%
        \includegraphics[width=0.48\textwidth]
        {Images/3_Baseline_Model_and_Methodology/3.3_Baseline_Model_Performance/focus_group/half_width/oxidizer_injector_temperature__w048pct_76p8mm.pdf}%
        \label{fig:validation_oxidizer_injector_temperature}%
    }
    \caption{Comparison of experimental and simulated injector temperatures.}
    \label{fig:validation_injector_temperatures}
\end{figure}
```

Prefer two figures per row, including mass flows. Three per row is opt-in and may be rejected by the layout audit. If a verified third-width version exists, choose `third_width/` files with `__w031pct_...mm.pdf` and set each `\includegraphics[width=0.31\textwidth]`. Use `\hfill` between the figures. If the plot is inside a subfigure or minipage already sized to the intended fraction, use `width=\linewidth` **inside** that box, not the fraction again. Ensure that the actual effective width is the intended fraction of the full thesis `\textwidth`, regardless of nesting.

For the existing chamber-pressure/shaft-speed overview, select the `overview_width` chamber pressure PDF and the two `half_width` shaft-speed PDFs. Keep the existing 0.72/0.48 widths (or use the exact corresponding manifest fractions if the script settings change). Put the chamber pressure in the first row and the shaft speeds in the second row. If the complete float cannot fit at the intended widths, split it across pages instead of adding a `height` cap that shrinks the fonts.

## 4. Use the manifest to verify selection and scaling

After a successful plotting run, `main.py` creates `thesis/figure_layout_manifest.json`. Copy or make this manifest available to Codex alongside the selected figures. It gives the actual script configuration and one record per tagged PDF, including:

- the path relative to the generated `thesis/` directory;
- original or normalized data, signal/plot type and layout;
- exact intended width fraction and printed width/height in millimetres;
- native PDF width and height in millimetres;
- target font sizes in TeX points.

The manifest is authoritative for the generated version; the 160 mm examples in this guide are illustrative. If figures are copied to a different directory, match by the exact size-tagged filename and by the dataset/plot-type context. Do not guess missing entries. If the manifest and the thesis width are inconsistent, request regeneration before changing the thesis.

For each inclusion, check that:

1. The source PDF is present, belongs to the correct dataset and plot type, and its filename width agrees with the manifest.
2. The effective LaTeX inclusion width equals `width_fraction * actual_thesis_text_width` (within normal rounding precision). Check both the fraction and millimetres, not just the directory name.
3. The expected printed height fits the chosen row or page. The scale factor is `inserted_width_mm / native_pdf_width_mm`. At the intended width, the target printed font sizes are 12/10 pt. At another width, multiply all targets by `inserted_width_mm / target_width_mm` to obtain the actual sizes.
4. PDF fonts are embedded and belong to Latin Modern Roman / Latin Modern Math (`LMRoman*`, `LMMath*`). `pdffonts path/to/file.pdf` can independently audit this; `pdfinfo` reports native page dimensions in PDF points. No fallback fonts or Type 3 glyphs should appear.
5. The actual thesis compiles without missing-figure errors, oversized floats, or text/legend clipping. Review the rendered pages visually, particularly third-width graphs, which have limited horizontal space. A crowded figure is not fixed by silently shrinking its text or changing its scientific data.

## 5. Updating the thesis repository

When asked to update the LaTeX source, inspect the existing `\includegraphics` commands and determine which layout variants they need. Choose the correct width-tagged PDFs, preserve their names when copying them into the relevant `Images/` directories, update the LaTeX paths and matching inclusion widths, and retain the existing semantic content, figure labels and cross-references. Check the compiled output and report any figure for which the source, layout variant or manifest entry is unavailable. Do not claim font sizes have been verified merely because the files exist.

If this guide is stored separately from your repository's `AGENTS.md`, add a reference to it in that file rather than replacing any existing repository instructions. For instance: `For thesis plots, follow CODEX_FIGURE_GUIDE.md and verify the current figure_layout_manifest.json.`

## 6. Readability and caching

Use only exported layouts with `layout_verified: true` and `fonts_verified: true` in the current manifest. Read `rejected_layouts` for missing narrow layouts; select the verified wider alternative, rearrange the row, or regenerate. Do not copy stale narrow files. The script keeps the 12/10 pt targets, uses fewer ticks when needed, and preserves inset legends where they do not obscure plotted data. Legends may be moved above a panel when otherwise obstructive. Final thesis rendering still needs visual inspection.

The default `thesis` mode now exports half-width mass-flow figures instead of third-width. `complete` attempts third-width variants, which may be rejected when the available width cannot support the requested typography. The `.plot_cache/` directory contains previously verified figures, keyed by their actual plotted inputs, typography, styles, script and width. It is not a source directory for the thesis.

## 7. Standard for future plotting scripts

Apply the same physical-width and typography contract to new plots in other LUMEN analysis scripts. Use the actual thesis text width, generate native-size vector PDFs, preserve scientific calculations and existing RWTH color conventions, and keep font and layout settings centralized. Use native LaTeX rendering with T1 and lmodern, including math; audit embedded fonts and reject unintended substitutions. Generate only requested widths by default; cache validated outputs using input data, code, configuration, style and rendering settings. Never skip validation merely to improve speed. Maintain existing filenames and directories for compatibility and add size-tagged variants. Record each new export in a manifest with native dimensions, intended width, font targets and validation status; do not mark unchecked plots as verified. Prefer wider layouts when narrow plots are unreadable. Keep comparison legends inset lower right when unobstructed; otherwise move them to a clear position or reserved space. For other scripts, preserve their existing scientific semantics, run selections, uncertainty definitions and plot conventions rather than copying the integrated-model analysis assumptions blindly. Compile and visually inspect representative thesis pages; report untested cases and assumptions explicitly.
