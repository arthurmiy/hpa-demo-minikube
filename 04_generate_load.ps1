param(
  [string]$Namespace = $env:NAMESPACE
)
$ErrorActionPreference = "Stop"
if (-not $Namespace -or $Namespace -eq "") { $Namespace = "hpa-demo" }

kubectl create namespace $Namespace --dry-run=client -o yaml | kubectl apply -f -
kubectl create serviceaccount default -n $Namespace


Write-Host ">> Creating load generator (busybox) that curls the service in a loop..."
kubectl delete pod load-generator -n $Namespace --ignore-not-found | Out-Null
kubectl run load-generator --image=busybox:1.28 -n $Namespace --restart=Never -- /bin/sh -c "while true; do wget -q -O- http://php-apache; done"

Write-Host ">> Following logs (Ctrl+C para parar)..."
kubectl logs -f pod/load-generator -n $Namespace
