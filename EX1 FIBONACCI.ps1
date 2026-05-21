Clear-Host

#ENTRADA DE DADOS
$quantidade = [int](Read-Host "Digite a quantidade de termos da sequência")

#VALORES INICIAIS
$a = 0
$b = 1

#SAÍDA DE DADOS
Write-Host ""
Write-Host "Sequência de Fibonacci:" -ForegroundColor Cyan

#LAÇO DE REPETIÇÃO
for ($i = 1; $i -le $quantidade; $i++) {

    Write-Host $a -ForegroundColor Yellow

    $temp = $a + $b
    $a = $b
    $b = $temp
}