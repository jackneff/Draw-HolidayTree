# Uglified and encoded version

$x, $h, $c, $s, $m, $n = 7, 4, "#", 0x1F31F, "SGFwcHkgSG9saWRheXMh", "`n"
$e = [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String($m))
$l = "-" * $e.length
$w = { Write-Host $e -ForegroundColor Red }
$t = {
    if ($env:TERM_PROGRAM -eq 'vscode') { (" " * ($x - 1)) + ([char]::ConvertFromUtf32($s)) }
    foreach ($i in (1..$h)) { Write-Host (" " * ($x - $i) + $c * ($i * 2)) -ForegroundColor Green }
    (" " * ($x - 1)) + ($c * 2)
}
Clear-Host
$n; & $t; $l; & $w; $l; $n