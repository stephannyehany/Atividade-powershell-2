Clear-Host

#GERA NÚMERO ALEATÓRIO ENTRE 1 E 20
$numeroSecreto = Get-Random -Minimum 1 -Maximum 21

#CONTADOR DE TENTATIVAS
$tentativas = 0

#VARIÁVEL DE CONTROLE
$acertou = $false

#TÍTULO
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "       JOGO DE ADIVINHAÇÃO         " -ForegroundColor Yellow
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "Tente adivinhar o número entre 1 e 20"
Write-Host ""

#LAÇO 
while ($acertou -eq $false) {

    #ENTRADA DE DADOS
    $palpite = [int](Read-Host "Digite seu palpite")

    
    $tentativas++

    #VERIFICA PALPITE
    if ($palpite -lt $numeroSecreto) {

        Write-Host "🔺 O número secreto é MAIOR!" -ForegroundColor Yellow
    }
    elseif ($palpite -gt $numeroSecreto) {

        Write-Host "🔻 O número secreto é MENOR!" -ForegroundColor Red
    }
    else {

        Write-Host ""
        Write-Host "🎉 PARABÉNS! VOCÊ ACERTOU!" -ForegroundColor Green
        Write-Host "✅ Número secreto: $numeroSecreto" -ForegroundColor Cyan
        Write-Host "📌 Tentativas realizadas: $tentativas" -ForegroundColor Magenta

        #MUDA VARIÁVEL 
        $acertou = $true
    }

    Write-Host ""
}

Start-Sleep -Seconds 1
#PERGUNTA SE DESEJA CONTINUAR
    
Write-Host ""
$resp = Read-Host "Deseja encerrar? (sim/nao)"

#VERIFICA RESPOSTA
if ($resp -eq "nao") {

    Write-Host "Continuando o jogo..." -ForegroundColor Green
    Start-Sleep -Seconds 1
}
else {

    Write-Host "🏁 Jogo encerrado." -ForegroundColor Red
}
