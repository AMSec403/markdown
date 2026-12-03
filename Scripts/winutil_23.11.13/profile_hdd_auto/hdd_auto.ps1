# 1. Aplicar preferencias de la columna derecha (Registro de Windows)
Write-Host "Aplicando preferencias visuales y de privacidad..." -ForegroundColor Cyan

# Desactivar Bing Search y sugerencias en el menú Inicio
reg add "HKCU\Software\Policies\Microsoft\Windows\Explorer" /v "DisableSearchBoxSuggestions" /t REG_DWORD /d 1 /f | Out-Null
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v "BingSearchEnabled" /t REG_DWORD /d 0 /f | Out-Null
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_IrisRecommendations" /t REG_DWORD /d 0 /f | Out-Null

# Quitar desenfoque (Acrylic Blur) en pantalla de inicio de sesión
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableAcrylicBackgroundOnLogon" /t REG_DWORD /d 1 /f | Out-Null

# Desactivar aceleración del mouse
reg add "HKCU\Control Panel\Mouse" /v "MouseSpeed" /t REG_SZ /d "0" /f | Out-Null
reg add "HKCU\Control Panel\Mouse" /v "MouseThreshold1" /t REG_SZ /d "0" /f | Out-Null
reg add "HKCU\Control Panel\Mouse" /v "MouseThreshold2" /t REG_SZ /d "0" /f | Out-Null

# Activar plan de Máximo Rendimiento (Ultimate Performance)
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 | Out-Null
$ultimatePlan = powercfg -list | Select-String "Ultimate Performance" | ForEach-Object { $_.ToString().Split()[3] }
if ($ultimatePlan) { powercfg -setactive $ultimatePlan }

# 2. Optimización crítica para Discos Mecánicos (Desactivar SysMain)
Write-Host "Desactivando SysMain para aliviar el disco mecanico..." -ForegroundColor Cyan
Stop-Service -Name "SysMain" -Force -ErrorAction SilentlyContinue
Set-Service -Name "SysMain" -StartupType Disabled -ErrorAction SilentlyContinue

# 3. Ejecutar WinUtil con tu perfil JSON de forma desatendida
Write-Host "Iniciando WinUtil con configuracion personalizada..." -ForegroundColor Green
$ConfigURL = "https://raw.githubusercontent.com/AMSec404/handbook/main/Scripts/winutil_23.11.13/profile_hdd_auto/hdd-profile.json"
Invoke-Expression "& { $(Invoke-RestMethod 'https://christitus.com/win') } -Config '$ConfigURL' -Run"
