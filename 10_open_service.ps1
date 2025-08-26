param(
  [string]$Namespace = $env:NAMESPACE
)
if (-not $Namespace -or $Namespace -eq "") { $Namespace = "hpa-demo" }

$ErrorActionPreference = "Stop"

Write-Host ">> Exposing service URL via minikube service..."
minikube service php-apache -n $Namespace --url
