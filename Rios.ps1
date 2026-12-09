for ($i = 1; $i -le 3; $i++) {
    Write-Host "--- Intento de conexion $i ---" -ForegroundColor Yellow
    
    Write-Host "Comprobando respuesta del servidor (8.8.8.8)..."
    Test-Connection -ComputerName 8.8.8.8 -Count 1
    
    $fechaHora = Get-Date -Format "dd/MM/yyyy HH:mm:ss"
    Write-Host "Hora de verificacion: $fechaHora" -ForegroundColor Cyan
    
    if ($i % 2 -eq 0) {
        Write-Host "Mensaje descriptivo: La iteracion $i es PAR." -ForegroundColor Green
    } else {
        Write-Host "Mensaje descriptivo: La iteracion $i es IMPAR." -ForegroundColor Magenta
    }
}

Write-Host "El monitoreo ha concluido con exito." -ForegroundColor Green