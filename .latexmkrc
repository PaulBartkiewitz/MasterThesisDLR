# Keep build artefacts in the project directory so that latexmk can write
# auxiliary files in the local workspace.
$out_dir = ".";
$pdf_mode = 1;
$interaction = 'nonstopmode';
$synctex = 1;
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
if ($^O eq 'MSWin32') {
    $ENV{'PATH'} = join(';', grep { !/\.exe[\\\/]?$/i } split(/;/, $ENV{'PATH'}));
}

