# Local incremental thesis builds

Build from the project root using the existing command:

    latexmk -pdf -interaction=nonstopmode -file-line-error main.tex

The project .latexmkrc stores the PDF, auxiliary files and dependency database in:

    %LOCALAPPDATA%/Codex/latex-build/Masterarbeit-DLR/

The compiled PDF is main.pdf in that cache directory. LaTeX Workshop is configured to open that output and build on save. After a successful build, latexmk also copies the current PDF to main.pdf in the project root, preserving the existing viewing workflow.

Keep the build cache between edits. Latexmk checks dependencies and runs pdfLaTeX and BibTeX when needed. Do not routinely clean auxiliary files or run separate manual pdfLaTeX/BibTeX builds against the source directory. Use one build at a time for the same output directory.

Existing warnings and missing bibliography entries still require separate correction. These settings preserve figure quality, fonts and the thesis template. They do not skip required cross-reference passes.

The PATH cleanup inside .latexmkrc affects compiler subprocesses only. If latexmk itself fails to start because a PATH entry names python.exe as a directory, remove that invalid entry from the invoking process or Windows environment.
