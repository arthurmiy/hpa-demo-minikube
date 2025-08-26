$ErrorActionPreference = "Stop"

param(
  [string]$Namespace = $env:NAMESPACE
)
if (-not $Namespace -or $Namespace -eq "") { $Namespace = "hpa-demo" }

Write-Host ">> Deleting HPA, load-generator, and app resources..."
kubectl delete hpa php-apache -n $Namespace --ignore-not-found
kubectl delete pod load-generator -n $Namespace --ignore-not-found
kubectl delete -f k8s/php-apache.yaml -n $Namespace --ignore-not-found
Write-Host ">> Done."