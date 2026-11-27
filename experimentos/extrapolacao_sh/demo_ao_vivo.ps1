# Demonstracao ao vivo: projecao dos harmonicos esfericos num modelo 3DGS real (CPU, sem treino).
#   powershell -ExecutionPolicy Bypass -File demo_ao_vivo.ps1
# -SemAbrir: so roda a projecao, sem abrir o Explorer e o SuperSplat.
param([switch]$SemAbrir)

$py = Join-Path $env:LOCALAPPDATA 'Programs\Python\Python311\python.exe'
$aqui = $PSScriptRoot
$pasta = Join-Path $aqui 'saidas\porsche'
$entrada = Join-Path $pasta 'porsche_original.ply'
$saida = Join-Path $pasta 'porsche_projetado.ply'

Write-Host ''
Write-Host 'Porsche 911 filmado com celular: cameras entre 0,4 e 3,8 graus de elevacao' -ForegroundColor Cyan
Write-Host ''
& $py (Join-Path $aqui 'projetar_ply.py') $entrada $saida --elev 0.4 3.8 --relatorio
Write-Host ''
Write-Host 'Abra os dois arquivos no SuperSplat (arraste para a janela) e gire ate a vista de cima:' -ForegroundColor Cyan
Write-Host "  $entrada"
Write-Host "  $saida"
if (-not $SemAbrir) {
    Start-Process explorer.exe -ArgumentList "`"$pasta`""
    Start-Process 'https://superspl.at/editor'
}
