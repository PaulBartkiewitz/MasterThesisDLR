use File::Path qw(make_path);
my $cache_root = $ENV{'LOCALAPPDATA'} || $ENV{'TEMP'};
$cache_root =~ s!\\!/!g;
$out_dir = "$cache_root/Codex/latex-build/Masterarbeit-DLR";
make_path($out_dir) unless -d $out_dir;
$pdf_mode = 1;
$interaction = 'nonstopmode';
$synctex = 1;
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
if ($^O eq 'MSWin32') {
    $ENV{'PATH'} = join(';', grep { !/\.exe[\\\/]?$/i } split(/;/, $ENV{'PATH'}));
}

# Keep the familiar project-root PDF current after successful builds.
$success_cmd = q{powershell -NoProfile -NonInteractive -Command "Copy-Item -LiteralPath '} . $out_dir . q{/main.pdf' -Destination 'main.pdf' -Force"};