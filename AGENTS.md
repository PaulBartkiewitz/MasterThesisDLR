# Master Thesis – Project Instructions

## 1. Project Context

This repository contains a scientific master's thesis conducted
at DLR Lampoldshausen in cooperation with RWTH Aachen University.

The thesis investigates transient modelling and simulation
of the LUMEN LOX/CH4 expander-bleed rocket engine.

Additional project knowledge is maintained in AI_Context/.
Consult the relevant context files before performing
scientific or structural modifications.

## 2. General Working Principles

- Only modify files relevant to the user's request.
- Preserve existing scientific findings and conclusions.
- Never fabricate experimental data, numerical results,
  references or physical explanations.
- Clearly distinguish assumptions, hypotheses and validated findings.
- Identify inconsistencies rather than silently resolving them.
- Ask before making significant structural changes.
- Respect confidentiality requirements.
- Do not upload project files to external services except for the
  authorised GitHub repository specified in Section 9.

## 3. Scientific Writing Style

- Use formal British scientific English.
- Maintain a concise, precise and objective writing style.
- Avoid unnecessary repetition and excessive paragraph separation.
- Avoid exaggerated or unsupported scientific claims.
- Preserve the logical argumentation of existing sections.
- Explain physical relationships clearly.
- Distinguish correlation from causation.
- Avoid unnecessary use of words such as "pronounced"
  and "constitutes".

## 4. Terminology

- Use "Original Model" for the original model.
- Use "Improved Model" for the improved model.
- Use "baseline model" where appropriate.
- Avoid the term "Full Model".
- Use "runs" instead of "operating trajectories".
- Distinguish between ramp-up and post-ramp-up.
- OTP: Oxidizer Turbopump.
- FTP: Fuel Turbopump.

## 5. LaTeX Requirements

- Preserve the existing thesis template.
- Preserve existing equation, figure and section labels.
- Use consistent LaTeX formatting.
- Check cross-references after structural modifications.
- Do not introduce additional packages unnecessarily.
- Do not modify Include/Packages.tex without approval.
- Preserve existing image paths.
- Use forward slashes in LaTeX file paths.
- Provide complete subsections when requested.
- Keep the existing automatic image placeholder functionality.

## 6. Bibliography Management

The repository bibliography is Bibliography.bib.

- Preserve existing citation keys.
- Check for duplicate entries before adding references.
- Never invent references or bibliographic information.
- Verify newly added references.
- Maintain consistent BibTeX formatting.
- Identify missing or unresolved citations.

## 7. Figures and Data

- Preserve the existing RWTH colour schemes.
- Oxidizer-related results: blue.
- Fuel-related results: orange.
- Preserve experimental uncertainty information.
- Distinguish individual runs, mean values and error bands.
- Do not modify original experimental data.
- Prefer PDF figures for scientific plots.
- Do not infer numerical results solely from visual inspection
  when numerical data are available.

## 8. Compilation

The main document is main.tex.

The local environment uses:
- Windows
- MiKTeX
- pdfLaTeX
- BibTeX
- Strawberry Perl
- Latexmk
- VS Code LaTeX Workshop

Compile from the project root using:

latexmk -pdf -interaction=nonstopmode -file-line-error main.tex

After significant LaTeX modifications:
- Check compilation.
- Investigate actual compilation errors.
- Report unresolved references and citations.
- Report newly introduced warnings.

Do not modify the thesis template merely to suppress warnings.

## 9. Git Version Control

- Review git status before significant modifications.
- Preserve unrelated user modifications.
- Never discard uncommitted changes.
- Never reset or rewrite Git history without explicit approval.
- After each completed set of thesis edits, rebuild the PDF, review
  the changes and commit the relevant source files and assets.
- Push each completed project update to origin/main after verifying
  that origin points to github.com/PaulBartkiewitz/MasterThesisDLR.
  Verify that the remote branch contains the commit.
- Include the latest successfully compiled main.pdf in each thesis
  update and verify that the remote copy matches the local PDF.
  Exclude unrelated edits, credentials and other generated build files.
  If synchronisation fails, preserve local work and report the issue.
- Summarise modified files after completing a task.

## 10. Persistent Project Knowledge

The AI_Context/ directory contains shared thesis knowledge.

- Consult the relevant context files before editing.
- Preserve established modelling decisions.
- Identify contradictions between context files and thesis content.
- Treat verified source data and user-approved findings as authoritative.
- Do not silently overwrite established scientific findings.
- Propose context updates when new findings are established.
