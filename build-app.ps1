# Builds the installable app (docs/) from index.html, the same page that's
# published on Claude. GitHub Pages serves docs/ at
# https://haleonard.github.io/lift-log/. Run after changing index.html:
#   powershell -ExecutionPolicy Bypass -File build-app.ps1
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$app = Join-Path $root 'docs'
$utf8 = New-Object System.Text.UTF8Encoding $false

$src = [System.IO.File]::ReadAllText((Join-Path $root 'index.html'), [System.Text.Encoding]::UTF8)
$version = Get-Date -Format 'yyyyMMddHHmmss'

$page = @"
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="theme-color" media="(prefers-color-scheme: light)" content="#f3f4f2">
<meta name="theme-color" media="(prefers-color-scheme: dark)" content="#111311">
<meta name="description" content="Log workouts set by set and track your progress.">
<link rel="manifest" href="manifest.webmanifest">
<link rel="icon" type="image/png" href="icons/icon-192.png">
<link rel="apple-touch-icon" href="icons/icon-192.png">
<style>:root{padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}[hidden]{display:none!important}</style>
</head>
<body>
$src
<script>
if ('serviceWorker' in navigator) addEventListener('load', () => navigator.serviceWorker.register('sw.js'));
</script>
</body>
</html>
"@
[System.IO.File]::WriteAllText((Join-Path $app 'index.html'), $page, $utf8)

$sw = [System.IO.File]::ReadAllText((Join-Path $root 'sw.template.js'), [System.Text.Encoding]::UTF8)
[System.IO.File]::WriteAllText((Join-Path $app 'sw.js'), $sw.Replace('__VERSION__', $version), $utf8)

"Built docs/ (version $version)"
