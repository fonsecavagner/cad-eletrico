$porta = 8765
$url = "http://localhost:$porta/"
$pasta = Join-Path (Split-Path $PSScriptRoot) 'app'
$tipos = @{ 'index.html'='text/html; charset=utf-8'; 'sw.js'='text/javascript'; 'manifest.webmanifest'='application/manifest+json'; 'icon-192.png'='image/png'; 'icon-512.png'='image/png' }
$s = New-Object System.Net.HttpListener
$s.Prefixes.Add($url)
try { $s.Start() } catch {
  Write-Host "A porta $porta ja esta em uso. Abrindo o navegador..."
  if (-not $env:CAD_SEM_NAVEGADOR) { Start-Process $url }
  exit 0
}
Write-Host "CAD Eletrico em $url  (deixe esta janela aberta)"
if (-not $env:CAD_SEM_NAVEGADOR) { Start-Process $url }
while ($s.IsListening) {
  $c = $s.GetContext()
  try {
    $nome = $c.Request.Url.AbsolutePath.TrimStart('/')
    if ($nome -eq '') { $nome = 'index.html' }
    if ($tipos.ContainsKey($nome)) {
      $b = [System.IO.File]::ReadAllBytes((Join-Path $pasta $nome))
      $c.Response.ContentType = $tipos[$nome]
      $c.Response.ContentLength64 = $b.Length
      $c.Response.OutputStream.Write($b, 0, $b.Length)
    } else { $c.Response.StatusCode = 404 }
  } catch { } finally { try { $c.Response.Close() } catch { } }
}
