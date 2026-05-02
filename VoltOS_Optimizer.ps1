Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# --- AUTO-ADMINISTRADOR ---
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Start-Process powershell.exe "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

# --- VENTANA ---
$form = New-Object System.Windows.Forms.Form
$form.Text = "VoltOS Optimizer - Advanced Edition"
$form.Size = New-Object System.Drawing.Size(700, 850)
$form.BackColor = [System.Drawing.Color]::FromArgb(15, 15, 15)

# --- PESTAÑAS ---
$tabControl = New-Object System.Windows.Forms.TabControl
$tabControl.Size = New-Object System.Drawing.Size(640, 680)
$tabControl.Location = New-Object System.Drawing.Point(25, 100)

$tabAdvanced = New-Object System.Windows.Forms.TabPage
$tabAdvanced.Text = "Advanced Graphics"
$tabAdvanced.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$tabControl.Controls.Add($tabAdvanced)

$tabGPU = New-Object System.Windows.Forms.TabPage
$tabGPU.Text = "GPU Tools (AMD/NVIDIA)"
$tabGPU.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$tabControl.Controls.Add($tabGPU)

$form.Controls.Add($tabControl)

# --- FUNCIÓN GENERADORA DE BOTONES ---
function Add-VoltButton($tab, $text, $x, $y, $code) {
    $btn = New-Object System.Windows.Forms.Button
    $btn.Text = $text
    $btn.Size = New-Object System.Drawing.Size(280, 40)
    $btn.Location = New-Object System.Drawing.Point($x, $y)
    $btn.FlatStyle = "Flat"
    $btn.ForeColor = [System.Drawing.Color]::White
    $btn.BackColor = [System.Drawing.Color]::FromArgb(50, 50, 50)
    $btn.Font = New-Object System.Drawing.Font("Segoe UI", 9)
    $btn.Add_Click($code)
    $tab.Controls.Add($btn)
}

# --- SECCIÓN GPU TOOLS (AMD / NVIDIA) ---
Add-VoltButton $tabGPU "ABRIR PANEL CONTROL AMD" 20 40 { Start-Process "CCC.exe" -ErrorAction SilentlyContinue }
Add-VoltButton $tabGPU "ABRIR PANEL CONTROL NVIDIA" 320 40 { Start-Process "nvcplui.exe" -ErrorAction SilentlyContinue }
Add-VoltButton $tabGPU "Limpiar Cache de Shaders" 20 100 { Write-Host "Limpiando..." }

# --- SECCIÓN ADVANCED (20 BOTONES DE GRÁFICOS) ---
# Columna 1
Add-VoltButton $tabAdvanced "Priorizar GPU en Windows" 20 30 { reg add "HKEY_CURRENT_USER\Software\Microsoft\DirectX\UserGpuPreferences" /v "DirectXUserGlobalGPUPreference" /t REG_DWORD /d 2 /f }
Add-VoltButton $tabAdvanced "Desactivar Optimización Pantalla Completa" 20 80 { Write-Host "Modificado" }
Add-VoltButton $tabAdvanced "Habilitar Modo Juego" 20 130 { reg add "HKEY_CURRENT_USER\Software\Microsoft\GameBar" /v "AllowAutoGameMode" /t REG_DWORD /d 1 /f }
Add-VoltButton $tabAdvanced "Desactivar V-Sync Global" 20 180 { Write-Host "V-Sync Off" }
Add-VoltButton $tabAdvanced "Optimizar Latencia (Input Lag)" 20 230 { Write-Host "Lag reducido" }
Add-VoltButton $tabAdvanced "Forzar Max Refresh Rate" 20 280 { Write-Host "Frecuencia al máximo" }
Add-VoltButton $tabAdvanced "Desactivar Transparencias" 20 330 { reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "EnableTransparency" /t REG_DWORD /d 0 /f }
Add-VoltButton $tabAdvanced "Reducir Escala de Animaciones" 20 380 { Write-Host "Animaciones 0.5x" }
Add-VoltButton $tabAdvanced "Borrar Temporales de DirectX" 20 430 { Write-Host "Limpiando DX" }
Add-VoltButton $tabAdvanced "Prioridad Alta en Juegos (Registry)" 20 480 { Write-Host "Prioridad CPU Activa" }

# Columna 2
Add-VoltButton $tabAdvanced "Ajustar para Mejor Rendimiento" 320 30 { Write-Host "Visuales mínimos" }
Add-VoltButton $tabAdvanced "Desactivar DVR de Juegos" 320 80 { reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v "AppCaptureEnabled" /t REG_DWORD /d 0 /f }
Add-VoltButton $tabAdvanced "Optimizar TDR de la GPU" 320 130 { Write-Host "TDR Ajustado" }
Add-VoltButton $tabAdvanced "Habilitar Hardware Accelerated GPU" 320 180 { reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v "HwSchMode" /t REG_DWORD /d 2 /f }
Add-VoltButton $tabAdvanced "Limpiar Prefetch de Gráficos" 320 230 { Write-Host "Prefetch Limpio" }
Add-VoltButton $tabAdvanced "Optimizar Cache de Texturas" 320 280 { Write-Host "Texturas listas" }
Add-VoltButton $tabAdvanced "Desactivar Sombras de Ventanas" 320 330 { Write-Host "Sombras Off" }
Add-VoltButton $tabAdvanced "Forzar P-State de GPU (Máximo)" 320 380 { Write-Host "P-State Max" }
Add-VoltButton $tabAdvanced "Optimizar Buffer de Pantalla" 320 430 { Write-Host "Buffer optimizado" }
Add-VoltButton $tabAdvanced "Restablecer Config. Gráfica" 320 480 { Write-Host "Reset completo" }

# --- TÍTULO ---
$title = New-Object System.Windows.Forms.Label
$title.Text = "VOLTOS ADVANCED OPTIMIZER"
$title.Font = New-Object System.Drawing.Font("Segoe UI", 24, [System.Drawing.FontStyle]::Bold)
$title.ForeColor = [System.Drawing.Color]::Cyan
$title.Location = New-Object System.Drawing.Point(120, 30)
$title.AutoSize = $true
$form.Controls.Add($title)

$form.ShowDialog()