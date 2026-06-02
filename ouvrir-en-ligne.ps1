$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$port = 8765
$url = "http://127.0.0.1:$port/"

Add-Type -AssemblyName System.Web

$listener = [System.Net.HttpListener]::new()
$listener.Prefixes.Add($url)
$listener.Start()

Start-Process $url
Write-Host "Serveur local demarre sur $url"
Write-Host "Laisse cette fenetre ouverte pendant l'utilisation de la carte."
Write-Host "Ferme-la pour arreter le serveur."

try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $requestPath = $context.Request.Url.AbsolutePath

        if ($requestPath -eq "/") {
            $requestPath = "/index.html"
        }

        $relativePath = [System.Web.HttpUtility]::UrlDecode($requestPath).TrimStart("/")
        $filePath = Join-Path $root $relativePath

        if ((Test-Path -LiteralPath $filePath) -and -not (Get-Item -LiteralPath $filePath).PSIsContainer) {
            $bytes = [System.IO.File]::ReadAllBytes($filePath)
            $extension = [System.IO.Path]::GetExtension($filePath).ToLowerInvariant()

            switch ($extension) {
                ".html" { $context.Response.ContentType = "text/html; charset=utf-8" }
                ".css"  { $context.Response.ContentType = "text/css; charset=utf-8" }
                ".js"   { $context.Response.ContentType = "application/javascript; charset=utf-8" }
                ".json" { $context.Response.ContentType = "application/json; charset=utf-8" }
                ".svg"  { $context.Response.ContentType = "image/svg+xml" }
                ".png"  { $context.Response.ContentType = "image/png" }
                ".jpg"  { $context.Response.ContentType = "image/jpeg" }
                ".jpeg" { $context.Response.ContentType = "image/jpeg" }
                default { $context.Response.ContentType = "application/octet-stream" }
            }

            $context.Response.ContentLength64 = $bytes.Length
            $context.Response.OutputStream.Write($bytes, 0, $bytes.Length)
        }
        else {
            $context.Response.StatusCode = 404
            $message = [System.Text.Encoding]::UTF8.GetBytes("Not found")
            $context.Response.OutputStream.Write($message, 0, $message.Length)
        }

        $context.Response.OutputStream.Close()
    }
}
finally {
    $listener.Stop()
    $listener.Close()
}
