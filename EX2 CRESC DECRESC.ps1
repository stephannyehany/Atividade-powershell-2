#LIMPA CONSOLE
Clear-Host

#ENTRADA DE DADOS
$inicio = [int](Read-Host "Digite o número inicial")
$fim = [int](Read-Host "Digite o número final")

#VERIF SE É CRESCENTE OU DECRESCENTE
if ($inicio -lt $fim) {

    Write-Host ""
    Write-Host "Contagem crescente" -ForegroundColor Green

    for ($i = $inicio; $i -le $fim; $i++) {

        Write-Host $i -ForegroundColor Yellow
        Start-Sleep -Milliseconds 500
    }
}
else {

    Write-Host ""
    Write-Host "Contagem decrescente" -ForegroundColor Red

    for ($i = $inicio; $i -ge $fim; $i--) {

        Write-Host $i -ForegroundColor Cyan
        Start-Sleep -Milliseconds 500
    }
}