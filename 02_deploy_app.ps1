param(
  [string]$Namespace = $env:NAMESPACE
)

$ErrorActionPreference = "Stop"

if (-not $Namespace -or $Namespace -eq "") { $Namespace = "hpa-demo" }

Write-Host ">> Applying Deployment and Service for php-apache..."
kubectl apply -f k8s/php-apache.yaml -n $Namespace

Write-Host ">> Waiting for deployment rollout..."
kubectl rollout status deployment/php-apache -n $Namespace --timeout=180s

Write-Host ">> Current resources (deploy,rs,pods,svc)"
kubectl get deploy,rs,pods,svc -l run=php-apache -n $Namespace
