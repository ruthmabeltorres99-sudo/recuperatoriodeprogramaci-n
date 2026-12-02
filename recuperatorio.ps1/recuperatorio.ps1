# GRUPO 2 - Prueba de conectividad a 8.8.8.8

for ($i = 1; $i -le 3; $i++) {
    Write-Output "-----------------------------------"
    Write-Output "Intento numero: $i"
    Write-Output "Fecha y hora de la verificacion: $(Get-Date)"

    $respuesta = Test-Connection -ComputerName 8.8.8.8 -Count 1 -Quiet

    if ($respuesta) {
        Write-Output "Resultado: Hay respuesta de 8.8.8.8."
    }
    else {
        Write-Output "Resultado: NO hay respuesta de 8.8.8.8."
    }

    if ($i % 2 -eq 0) {
        Write-Output "La iteracion $i es PAR."
    }
    else {
        Write-Output "La iteracion $i es IMPAR."
    }
}

Write-Output "-----------------------------------"
Write-Output "El monitoreo ha concluido con exito."