git ls-files | ForEach-Object {
    $f = Get-Item -LiteralPath $_ -ErrorAction SilentlyContinue
    if ($f) {
        [PSCustomObject]@{
            MB = [math]::Round($f.Length / 1MB, 1)
            Path = $f.FullName
        }
    }
} | Sort-Object MB -Descending | Select-Object -First 25 | Format-Table -AutoSize