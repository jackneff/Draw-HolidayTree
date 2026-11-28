# Draws a tree and sends a greeting in powershell console
# If you run in vscode there's a bonus

param (
    [int]$StartXPos = 7,
    [int]$TreeHeight = 4,
    [string]$Char = "#",
    [string]$Message = "Happy Holidays!",
    [string]$StarUtf32 = 0x1F31F,
    [string]$NewLine = "`n"
)
$Star = [char]::ConvertFromUtf32($StarUtf32)
$DashedLine = "-" * $MessageDecoded.Length
Clear-Host
$NewLine

# if vscode draw star
if ($env:TERM_PROGRAM -eq 'vscode') { " " * ($StartXPos - 1) + $Star }

# draw tree
foreach ($i in (1..$TreeHeight)) { 
    Write-Host (" " * ($StartXPos - $i) + $Char * ($i * 2)) -ForegroundColor Green 
}

# draw tree trunk
(" " * ($StartXPos - 1)) + ($Char * 2)

# draw sign
$DashedLine
Write-Host $MessageDecoded -ForegroundColor Red
$DashedLine

$NewLine


