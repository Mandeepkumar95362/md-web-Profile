param(
  [switch]$OpenBrowser
)

$ErrorActionPreference = "Stop"
$port = 8080
$url = "http://localhost:$port/"
$root = [System.IO.Path]::GetFullPath($PSScriptRoot)
$rootPrefix = $root.TrimEnd([System.IO.Path]::DirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar

try {
  $existing = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 2
  if ($existing.StatusCode -eq 200 -and $existing.Content.Contains('id="primary-nav"')) {
    Write-Output "Portfolio ready: $url"
    if ($OpenBrowser) {
      Start-Process $url
    }
    return
  }
} catch {
  # No server is listening yet; start the portfolio server below.
}

$listener = [System.Net.HttpListener]::new()
$listener.Prefixes.Add($url)

try {
  $listener.Start()
} catch {
  throw "Could not start the local server at $url. Close the other app using port $port and try again. $($_.Exception.Message)"
}

$contentTypes = @{
  ".css" = "text/css; charset=utf-8"
  ".html" = "text/html; charset=utf-8"
  ".ico" = "image/x-icon"
  ".jpeg" = "image/jpeg"
  ".jpg" = "image/jpeg"
  ".js" = "text/javascript; charset=utf-8"
  ".png" = "image/png"
  ".svg" = "image/svg+xml"
  ".webp" = "image/webp"
}

function Send-Response {
  param(
    [System.Net.HttpListenerContext]$Context,
    [int]$StatusCode,
    [string]$ContentType,
    [byte[]]$Body
  )

  $Context.Response.StatusCode = $StatusCode
  $Context.Response.ContentType = $ContentType
  $Context.Response.ContentLength64 = $Body.Length

  if ($Context.Request.HttpMethod -ne "HEAD" -and $Body.Length -gt 0) {
    $Context.Response.OutputStream.Write($Body, 0, $Body.Length)
  }

  $Context.Response.Close()
}

Write-Output "Starting portfolio server on port $port..."
Write-Output "Portfolio ready: $url"
if ($OpenBrowser) {
  Start-Process $url
}

try {
  while ($listener.IsListening) {
    $context = $listener.GetContext()

    if ($context.Request.HttpMethod -ne "GET" -and $context.Request.HttpMethod -ne "HEAD") {
      $body = [System.Text.Encoding]::UTF8.GetBytes("Method not allowed")
      Send-Response -Context $context -StatusCode 405 -ContentType "text/plain; charset=utf-8" -Body $body
      continue
    }

    $requestedPath = [Uri]::UnescapeDataString($context.Request.Url.AbsolutePath.TrimStart("/"))
    if ([string]::IsNullOrWhiteSpace($requestedPath)) {
      $requestedPath = "index.html"
    }

    $relativePath = $requestedPath.Replace("/", [System.IO.Path]::DirectorySeparatorChar)
    $filePath = [System.IO.Path]::GetFullPath([System.IO.Path]::Combine($root, $relativePath))
    if (-not $filePath.StartsWith($rootPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
      $body = [System.Text.Encoding]::UTF8.GetBytes("Not found")
      Send-Response -Context $context -StatusCode 404 -ContentType "text/plain; charset=utf-8" -Body $body
      continue
    }

    if (-not (Test-Path -LiteralPath $filePath -PathType Leaf)) {
      $body = [System.Text.Encoding]::UTF8.GetBytes("Not found")
      Send-Response -Context $context -StatusCode 404 -ContentType "text/plain; charset=utf-8" -Body $body
      continue
    }

    $extension = [System.IO.Path]::GetExtension($filePath).ToLowerInvariant()
    $contentType = $contentTypes[$extension]
    if (-not $contentType) {
      $contentType = "application/octet-stream"
    }

    $body = [System.IO.File]::ReadAllBytes($filePath)
    Send-Response -Context $context -StatusCode 200 -ContentType $contentType -Body $body
  }
} finally {
  $listener.Stop()
  $listener.Close()
}
