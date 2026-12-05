<#
.SYNOPSIS
    Hue Sound Express - May chu xem truoc cuc bo 0d (PowerShell 5.1+ thuan, khong can cai them phan mem).
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\xem-truoc.ps1
#>
param(
    [int]$Port = 8080
)

$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$root = (Get-Location).Path
$prefix = "http://localhost:$Port/"

$mimeTypes = @{
    ".html" = "text/html; charset=utf-8"
    ".htm"  = "text/html; charset=utf-8"
    ".css"  = "text/css; charset=utf-8"
    ".js"   = "application/javascript; charset=utf-8"
    ".json" = "application/json; charset=utf-8"
    ".xml"  = "application/xml; charset=utf-8"
    ".txt"  = "text/plain; charset=utf-8"
    ".svg"  = "image/svg+xml"
    ".png"  = "image/png"
    ".jpg"  = "image/jpeg"
    ".jpeg" = "image/jpeg"
    ".webp" = "image/webp"
    ".gif"  = "image/gif"
    ".ico"  = "image/x-icon"
    ".mp3"  = "audio/mpeg"
    ".m4a"  = "audio/mp4"
    ".woff2"= "font/woff2"
}

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add($prefix)
try {
    $listener.Start()
} catch {
    Write-Host "[LOI] Cong $Port dang ban hoac chua duoc cap quyen. Thu chay voi cong khac: powershell -ExecutionPolicy Bypass -File .\xem-truoc.ps1 -Port 8088" -ForegroundColor Red
    exit 1
}

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " HUE SOUND EXPRESS - XEM TRUOC CUC BO (LOCAL PREVIEW)" -ForegroundColor Cyan
Write-Host " Dia chi : $prefix" -ForegroundColor Green
Write-Host " Thu muc : $root" -ForegroundColor Gray
Write-Host " Nhan Ctrl + C trong cua so nay de dung may chu xem truoc." -ForegroundColor Yellow
Write-Host "==========================================================" -ForegroundColor Cyan

Start-Process $prefix

try {
    while ($listener.IsListening) {
        $ctxTask = $listener.GetContextAsync()
        while (-not $ctxTask.AsyncWaitHandle.WaitOne(250)) { }
        $ctx = $ctxTask.GetAwaiter().GetResult()
        $req = $ctx.Request
        $res = $ctx.Response

        $urlPath = [Uri]::UnescapeDataString($req.Url.AbsolutePath)
        $relPath = $urlPath.TrimStart('/').Replace('/', '\')
        if ([string]::IsNullOrWhiteSpace($relPath)) { $relPath = "index.html" }

        $fullPath = Join-Path $root $relPath
        if (Test-Path $fullPath -PathType Container) {
            $fullPath = Join-Path $fullPath "index.html"
        }

        if (Test-Path $fullPath -PathType Leaf) {
            $ext = [System.IO.Path]::GetExtension($fullPath).ToLowerInvariant()
            $res.ContentType = if ($mimeTypes.ContainsKey($ext)) { $mimeTypes[$ext] } else { "application/octet-stream" }
            $res.Headers.Add("Cache-Control", "no-store")
            $bytes = [System.IO.File]::ReadAllBytes($fullPath)
            $res.ContentLength64 = $bytes.Length
            $res.OutputStream.Write($bytes, 0, $bytes.Length)
        } else {
            $res.StatusCode = 404
            $msg = [System.Text.Encoding]::UTF8.GetBytes("404 Not Found: $urlPath")
            $res.OutputStream.Write($msg, 0, $msg.Length)
        }
        $res.OutputStream.Close()
    }
} finally {
    if ($listener.IsListening) { $listener.Stop() }
    $listener.Close()
    Write-Host "`nDa dung may chu xem truoc cuc bo." -ForegroundColor Yellow
}
