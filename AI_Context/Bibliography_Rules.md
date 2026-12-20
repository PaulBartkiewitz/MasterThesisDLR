# Bibliography rules
Local source: `Bibliography.bib`. Earlier ChatGPT workflow maintained a canonical Library copy at `/Ma Thesis/Master_Bibliography.bib`. Codex has no assumed access to this Library. Treat local file as working source; reconcile externally supplied updates by reviewed merge, never overwrite blindly.

- Preserve existing citation keys and formatting. Check duplicate DOI/title/author/year and conflicting metadata.
- Verify new references from authoritative sources, distinguish papers from theses, and never fabricate metadata or keys.
- Prior discussion references include Bergman et al., Fundamentals of Heat and Mass Transfer, 8th ed. (2017), key `Bergman2017HeatTransfer`; Hahn 2019/2023 turbine design/transient studies; SKF 2006; Hong 2013; Saraf 2021; Sirakov & Casey 2011; Kazemi Bakhshmand 2021. These are leads, not verified complete entries. Check actual keys and sources.
- Earlier unresolved citation warnings included HuzelHuang1992, Gulczynski2023Turbopump, Traudt2024LUMEN, Dresia2023DesignControl, Klein2023ChilldownLUMEN, Ljung1999, Ljung2002 and Arps2021; recheck current log rather than assuming still missing.
- Use BibTeX via latexmk; verify unresolved references after recompilation. Do not replace missing citations with unrelated references merely to suppress warnings.
