$dest = Join-Path $env:LOCALAPPDATA 'CadEletrico'
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item -Recurse -Force (Join-Path (Split-Path $PSScriptRoot) 'app'), $PSScriptRoot $dest
$sh = New-Object -ComObject WScript.Shell
foreach ($onde in 'Desktop','Programs') {
  $a = $sh.CreateShortcut((Join-Path ([Environment]::GetFolderPath($onde)) 'CAD Eletrico.lnk'))
  $a.TargetPath = Join-Path $dest 'sistema\iniciar-windows.bat'
  $a.WorkingDirectory = $dest
  $a.IconLocation = Join-Path $dest 'sistema\cad.ico'
  $a.WindowStyle = 7
  $a.Save()
}
Write-Host 'Instalado. Use o atalho CAD Eletrico na area de trabalho ou no menu Iniciar.'
