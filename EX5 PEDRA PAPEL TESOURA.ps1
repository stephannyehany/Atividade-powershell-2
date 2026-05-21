Clear-Host

#OPÇÕES
$opcoes = "Pedra", "Papel", "Tesoura"

#ESCOLHA pc
$computador = $opcoes | Get-Random

#MENU
Write-Host "=============================" -ForegroundColor Cyan
Write-Host "1 - Pedra 🤜 "
Write-Host "2 - Papel 🧻 "
Write-Host "3 - Tesoura ✂"
Write-Host "=============================" -ForegroundColor Cyan

#ENTRADA DE DADOS
$jogada = [int](Read-Host "Escolha uma opção")

#CONVERTE ESCOLHA
$usuario = $opcoes[$jogada - 1]

#SAÍDA
Write-Host ""
Write-Host "Você escolheu: $usuario" -ForegroundColor Yellow
Write-Host "Computador escolheu: $computador" -ForegroundColor Cyan
Write-Host ""

#CONDICIONAIS
if ($usuario -eq $computador) {

    Write-Host "EMPATE!" -ForegroundColor Yellow
}
elseif (
    ($usuario -eq "Pedra" -and $computador -eq "Tesoura") -or
    ($usuario -eq "Papel" -and $computador -eq "Pedra") -or
    ($usuario -eq "Tesoura" -and $computador -eq "Papel")
) {

    Write-Host "VOCÊ VENCEU!" -ForegroundColor Green
}
else {

    Write-Host "COMPUTADOR VENCEU!" -ForegroundColor Red
}
Start-Sleep -Seconds 1
#PERGUNTA SE DESEJA CONTINUAR
    
Write-Host ""
$resp = Read-Host "Deseja continuar? (sim/nao)"

#VERIFICA RESPOSTA
if ($resp -eq "sim") {

    Write-Host "Continuando o jogo..." -ForegroundColor Green
    Start-Sleep -Seconds 1
}
else {

    Write-Host "🚪 Jogo encerrado." -ForegroundColor Red
}