# Installs the setup file and checks how the app behaves on a real Windows:
#   installer\windows_check.ps1 <setup.exe> <folder for pictures>
param([string]$Setup, [string]$Pictures)
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force $Pictures | Out-Null
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
$failed = 0

function Picture($name) {
  $b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
  $image = New-Object System.Drawing.Bitmap $b.Width, $b.Height
  [System.Drawing.Graphics]::FromImage($image).CopyFromScreen($b.Location, [System.Drawing.Point]::Empty, $b.Size)
  $image.Save((Join-Path (Resolve-Path $Pictures) "$name.png"))
}
function Check($what, $ok) {
  Write-Host "$(if ($ok) { 'ok    ' } else { 'FAILED' }) $what"
  if (-not $ok) { $script:failed++ }
}
function Aupa { @(Get-Process aupa -ErrorAction SilentlyContinue) }
# Only a visible window without an owner counts as the main window.
function Window { (Aupa | Where-Object MainWindowHandle -ne 0 | Measure-Object).Count }

Start-Process $Setup '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART' -Wait
$app = "$env:LOCALAPPDATA\Programs\Aupa\aupa.exe"
Check 'installs for the current user' (Test-Path $app)
Check 'is in the Start menu' (Test-Path "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Aupa.lnk")

Start-Process $app '--at-login'; Start-Sleep 12
Picture 'login'
Check 'runs after login' ((Aupa).Count -eq 1)
Check 'has no window after login' ((Window) -eq 0)

Start-Process $app; Start-Sleep 6
Picture 'opened'
Check 'opening it again does not start a second copy' ((Aupa).Count -eq 1)
Check 'opening it again shows the window' ((Window) -eq 1)

Aupa | ForEach-Object { $_.CloseMainWindow() | Out-Null }; Start-Sleep 3
Picture 'closed'
Check 'keeps running after closing the window' ((Aupa).Count -eq 1)
Check 'has no window after closing it' ((Window) -eq 0)

Start-Process "$env:LOCALAPPDATA\Programs\Aupa\unins000.exe" '/VERYSILENT /SUPPRESSMSGBOXES' -Wait; Start-Sleep 5
Check 'uninstalls' (-not (Test-Path $app))
Check 'stops when it is uninstalled' ((Aupa).Count -eq 0)
exit $failed
