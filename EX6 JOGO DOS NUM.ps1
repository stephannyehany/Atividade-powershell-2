    Clear-Host

    Write-Host "======= ✨ JOGO DE ADIVINHAÇÃO ✨ =======" -ForegroundColor Magenta
    do {
    
    # Sorteia um número entre 50 e 100 
  
    $numeroSorteado = Get-Random -Minimum 50 -Maximum 101
    
    $tentativas = 6
    $acertou = $false

    Write-Host "O sistema sorteou um número entre 50 e 100."
    Write-Host "Você tem $tentativas palpites para acertar!`n" -ForegroundColor Yellow

    # Laço para as 6 tentativas
    for ($i = 1; $i -le $tentativas; $i++) {
        $palpite = [int](Read-Host "Palpite $i - Digite seu número")

        if ($palpite -eq $numeroSorteado) {
            Write-Host "Parabéns, você acertou o número é: $numeroSorteado" -ForegroundColor Green
            $acertou = $true
            break # Sai do laço 'for' pois acertou
        }
        elseif ($palpite -lt $numeroSorteado) {
            Write-Host "Digite um número maior" -ForegroundColor Yellow
        }
        else {
            Write-Host "Digite um número menor" -ForegroundColor Yellow
        }
    }

    # Verifica se o jogador perdeu
    if (-not $acertou) {
        Write-Host "Você perdeu! o número sorteado era: $numeroSorteado" -ForegroundColor Red
    }

    Write-Host "-----------------------------------"
    $jogarNovamente = Read-Host "Deseja jogar novamente? (S/N)"

} while ($jogarNovamente -eq "S" -or $jogarNovamente -eq "s")

Write-Host " Obrigado por jogar! Saindo..." -ForegroundColor Green
Start-Sleep -Seconds 2