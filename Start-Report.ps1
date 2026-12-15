$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$expected = Join-Path $env:USERPROFILE 'Downloads\sales-profitability-dashboard\data\raw\sample_-_superstore.xlsx'
$local = Join-Path $root 'data\raw\sample_-_superstore.xlsx'
if (Test-Path -LiteralPath $local) { $source = $local }
elseif (Test-Path -LiteralPath $expected) { $source = $expected }
else {
    Add-Type -AssemblyName System.Windows.Forms
    $dialog = New-Object System.Windows.Forms.OpenFileDialog
    $dialog.Title = 'Select your Superstore Excel workbook'
    $dialog.Filter = 'Excel workbook (*.xlsx)|*.xlsx'
    if ($dialog.ShowDialog() -ne [System.Windows.Forms.DialogResult]::OK) { return }
    $source = $dialog.FileName
}
$path = Join-Path $root 'Sales.SemanticModel\definition\expressions.tmdl'
$content = [System.IO.File]::ReadAllText($path)
$mPath = $source.Replace('"','""')
$first = 'expression SourceFile = "' + $mPath + '" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=true]'
$lines = $content -split "\r?\n", 2
if (-not $lines[0].StartsWith('expression SourceFile = ')) { throw 'SourceFile expression not found. Use Edit Parameters in Power BI.' }
[System.IO.File]::WriteAllText($path, ($first + "`n" + $lines[1]), (New-Object System.Text.UTF8Encoding($false)))
Write-Host "Source: $source"
Start-Process -FilePath (Join-Path $root 'Sales.pbip')
