Clear-Host

#GERA N ALEATÓRIO
$numero = Get-Random -Minimum 1 -Maximum 21

#SAÍDA
Write-Host "NÚMERO SORTEADO: $numero" -ForegroundColor Cyan
Write-Host ""
Write-Host "TABUADA:" -ForegroundColor Yellow

#LAÇO DE REPETIÇÃO
for ($i = 1; $i -le 10; $i++) {

    $resultado = $numero * $i

    Write-Host "$numero x $i = $resultado"
}
