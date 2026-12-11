# G-Translate - serveur local securise (localhost = contexte securise pour Chrome)
# Sert index.html sur http://localhost:8765/ pour que le micro soit autorisable.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$port = 8765
$prefix = "http://localhost:$port/"
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add($prefix)
try {
    $listener.Start()
} catch {
    Write-Host "Le port $port est deja utilise. G-Translate tourne peut-etre deja : ouvrez $prefix"
    Start-Process $prefix
    exit
}
Write-Host "G-Translate demarre en mode securise : $prefix"
Write-Host "Laissez cette fenetre ouverte pendant l'utilisation. Fermez-la pour arreter."
Start-Process $prefix
$mime = @{
    '.html' = 'text/html; charset=utf-8'
    '.js' = 'text/javascript; charset=utf-8'
    '.webmanifest' = 'application/manifest+json; charset=utf-8'
    '.json' = 'application/json; charset=utf-8'
    '.png' = 'image/png'
    '.css' = 'text/css; charset=utf-8'
}
while ($listener.IsListening) {
    try {
        $ctx = $listener.GetContext()
        $path = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath)
        if ($path -eq '/') { $path = '/index.html' }
        $file = Join-Path $root ($path.TrimStart('/') -replace '/', '\')
        if ((Test-Path $file -PathType Leaf) -and $file.StartsWith($root)) {
            $bytes = [IO.File]::ReadAllBytes($file)
            $ext = [IO.Path]::GetExtension($file).ToLower()
            if ($mime.ContainsKey($ext)) { $ctx.Response.ContentType = $mime[$ext] }
            $ctx.Response.Headers.Add('Cache-Control', 'no-cache')
            $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
        } else {
            $ctx.Response.StatusCode = 404
        }
        $ctx.Response.Close()
    } catch {
        # requete interrompue : on continue
    }
}
