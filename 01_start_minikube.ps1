param(
  [string]$Namespace = $env:NAMESPACE
)
$ErrorActionPreference = "Stop"

# Definir namespace
$Namespace = $env:NAMESPACE
if (-not $Namespace -or $Namespace -eq "") { $Namespace = "hpa-demo" }

Write-Host ">> Garantindo que namespace '$Namespace' existe..."
kubectl create namespace $Namespace --dry-run=client -o yaml | kubectl apply -f -


Write-Host ">> Starting minikube..."
try {
  minikube status *> $null
} catch {
  # If status fails, try to start with docker driver by default
  minikube start --driver=docker
}

Write-Host ">> Creating namespace '$Namespace' (if not exists)..."
$ns = kubectl get ns $Namespace 2>$null
if (-not $?) { kubectl create namespace $Namespace | Out-Null }

Write-Host ">> Set kubectl context to '$Namespace'..."
kubectl config set-context --current --namespace="$Namespace" | Out-Null

Write-Host ">> Enabling metrics-server addon..."
minikube addons enable metrics-server

Write-Host ">> Waiting for metrics-server rollout (kube-system)..."
# Best effort wait (ignore errors if not found yet)
kubectl rollout status deployment/metrics-server -n kube-system --timeout=180s 2>$null

Write-Host ">> Sanity checks"
kubectl get apiservices | Select-String metrics | Out-String | Write-Host
kubectl top nodes 2>$null | Out-String | Write-Host

Write-Host ">> Done."
