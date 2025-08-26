$ErrorActionPreference = "Stop"

# Namespace via env var ou padrão
$Namespace = $env:NAMESPACE
if (-not $Namespace -or $Namespace -eq "") { $Namespace = "hpa-demo" }

# Garante que o namespace exista (idempotente)
Write-Host ">> Garantindo namespace '$Namespace'..."
kubectl create namespace $Namespace --dry-run=client -o yaml | kubectl apply -f -

# Modo: 'kubectl' (autoscale) ou 'yaml' (manifesto declarativo)
$Mode = "kubectl"  # altere para "yaml" se quiser usar k8s\hpa.yaml

if ($Mode -eq "kubectl") {
    Write-Host ">> Criando HPA via kubectl autoscale (CPU 50%, min=1, max=10)..."
    kubectl autoscale deployment php-apache --cpu-percent=50 --min=1 --max=10 --namespace $Namespace
} else {
    Write-Host ">> Aplicando HPA declarativo (k8s/hpa.yaml)..."
    kubectl apply -f k8s/hpa.yaml --namespace $Namespace
}

Write-Host ">> HPA status:"
kubectl get hpa --namespace $Namespace
