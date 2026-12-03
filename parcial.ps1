PS C:\Windows\system32> # GRUPO 2 - Prueba de conectividad a 8.8.8.8
PS C:\Windows\system32>
PS C:\Windows\system32> for ($i = 1; $i -le 3; $i++) {
>>     Write-Output "-----------------------------------"
>>     Write-Output "Intento numero: $i"
>>     Write-Output "Fecha y hora de la verificacion: $(Get-Date)"
>>
>>     $respuesta = Test-Connection -ComputerName 8.8.8.8 -Count 1 -Quiet
>>
>>     if ($respuesta) {
>>         Write-Output "Resultado: Hay respuesta de 8.8.8.8."
>>     }
>>     else {
>>         Write-Output "Resultado: NO hay respuesta de 8.8.8.8."
>>     }
>>
>>     if ($i % 2 -eq 0) {
>>         Write-Output "La iteracion $i es PAR."
>>     }
>>     else {
>>         Write-Output "La iteracion $i es IMPAR."
>>     }
>> }
-----------------------------------
Intento numero: 1
Fecha y hora de la verificacion: 12/03/2026 20:27:27
Resultado: Hay respuesta de 8.8.8.8.
La iteracion 1 es IMPAR.
-----------------------------------
Intento numero: 2
Fecha y hora de la verificacion: 12/03/2026 20:27:28
Resultado: Hay respuesta de 8.8.8.8.
La iteracion 2 es PAR.
-----------------------------------
Intento numero: 3
Fecha y hora de la verificacion: 12/03/2026 20:27:28
Resultado: Hay respuesta de 8.8.8.8.
La iteracion 3 es IMPAR.
PS C:\Windows\system32>
PS C:\Windows\system32> Write-Output "-----------------------------------"
-----------------------------------
PS C:\Windows\system32> Write-Output "El monitoreo ha concluido con exito."