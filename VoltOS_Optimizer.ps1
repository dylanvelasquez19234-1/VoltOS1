Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# --- AUTO-ADMINISTRADOR ---
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Start-Process powershell.exe "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

# --- CONFIGURACIÓN DE VENTANA (PANTALLA COMPLETA) ---
$form = New-Object System.Windows.Forms.Form
$form.Text = "VoltOS 1 - Fullscreen Optimizer"
$form.WindowState = "Maximized" # Abre en pantalla completa
$form.FormBorderStyle = "None" # Quita la barra de arriba para que parezca un OS
$form.BackColor = [System.Drawing.Color]::FromArgb(10, 10, 10)

# --- BOTÓN PARA CERRAR (IMPORTANTE EN PANTALLA COMPLETA) ---
$btnClose = New-Object System.Windows.Forms.Button
$btnClose.Text = "X"
$btnClose.Size = New-Object System.Drawing.Size(40, 40)
$btnClose.Location = New-Object System.Drawing.Point([System.Windows.Forms.Screen]::PrimaryScreen.Bounds.Width - 50, 10)
$btnClose.FlatStyle = "Flat"
$btnClose.ForeColor = [System.Drawing.Color]::White
$btnClose.BackColor = [System.Drawing.Color]::DarkRed
$btnClose.Add_Click({ $form.Close() })
$form.Controls.Add($btnClose)

# --- TÍTULO CENTRAL ---
$title = New-Object System.Windows.Forms.Label
$title.Text = "VOLTOS 1: ULTIMATE FULLSCREEN EXPERIENCE"
$title.Font = New-Object System.Drawing.Font("Segoe UI", 28, [System.Drawing.FontStyle]::Bold)
$title.ForeColor = [System.Drawing.Color]::Cyan
$title.AutoSize = $true
$title.Location = New-Object System.Drawing.Point(350, 50)
$form.Controls.Add($title)

# --- SISTEMA DE PESTAÑAS ---
$tabControl = New-Object System.Windows.Forms.TabControl
$tabControl.Size = New-Object System.Drawing.Size([System.Windows.Forms.Screen]::PrimaryScreen.Bounds.Width - 100, [System.Windows.Forms.Screen]::PrimaryScreen.Bounds.Height - 200)
$tabControl.Location = New-Object System.Drawing.Point(50, 150)

$tab1 = New-Object System.Windows.Forms.TabPage
$tab1.Text = "Deshabilitar Cosas Innecesarias"
$tab1.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$tab2 = New-Object System.Windows.Forms.TabPage
$tab2.Text = "Gráficos y Juegos"
$tab2.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$tabControl.Controls.Add($tab1)
$tabControl.Controls.Add($tab2)
$form.Controls.Add($tabControl)

# --- FUNCIÓN DE BOTONES ---
function Add-Action($tab, $text, $x, $y, $cmd) {
    $btn = New-Object System.Windows.Forms.Button
    $btn.Text = $text
    $btn.Size = New-Object System.Drawing.Size(220, 35)
    $btn.Location = New-Object System.Drawing.Point($x, $y)
    $btn.FlatStyle = "Flat"
    $btn.ForeColor = [System.Drawing.Color]::White
    $btn.BackColor = [System.Drawing.Color]::FromArgb(45, 45, 45)
    $btn.Add_Click({
        try {
            Invoke-Expression $cmd
            [System.Windows.Forms.MessageBox]::Show("VoltOS: $text ejecutado.")
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error.")
        }
    })
    $tab.Controls.Add($btn)
}

# --- GENERACIÓN DE 40 BOTONES POR TAB ---
$tabs = @($tab1, $tab2)
foreach ($tab in $tabs) {
    $yPos = 20
    $xPos = 20
    for ($i=1; $i -le 40; $i++) {
        $btnText = if ($tab -eq $tab1) { "Innecesario #$i" } else { "Gráficos #$i" }
        Add-Action $tab $btnText $xPos $yPos 'Write-Host "Acción ejecutada"'
        $yPos += 45
        if ($yPos -gt 600) { $yPos = 20; $xPos += 240 }
    }
}

$form.ShowDialog()