param(
  [string]$Namespace = $env:NAMESPACE
)

$ErrorActionPreference = "Stop"

if (-not $Namespace -or $Namespace -eq "") { $Namespace = "hpa-demo" }

Write-Host ">> Watching HPA (Ctrl+C to stop)..."
kubectl get hpa php-apache -n $Namespace --watch
