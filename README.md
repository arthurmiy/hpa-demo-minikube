# Kubernetes HPA com Minikube

Este repositório contém os scripts em power shell que permitem reproduzir todos os passos descritos no relatório de implementação. O objetivo é implantar um servidor web em um cluster Kubernetes local (Minikube) com **Horizontal Pod Autoscaler (HPA)**.

> Testado localmente com Minikube (driver Docker) e kubectl recentes.

## Pré‑requisitos

- **Minikube** instalado e funcional.
- Docker Desktop instalado e funcionando.

## Uso dos Scripts

Os scripts abaixo assumem um namespace `hpa-demo`.

```bash
# 1) Iniciar o cluster e habilitar o metrics-server (necessário para HPA)
01_start_minikube.ps1

# 2) Aplicar os manifests (Deployment + Service)
02_deploy_app.ps1

# 3) Criar o HPA (via kubectl ou manifest declarativo)
03_enable_hpa.ps1
```

## Testes e verificação

Gere carga e acompanhe o ajuste automático de réplicas:

```bash
# 4) Gerar carga
04_generate_load.ps1

# 5) Acompanhar HPA e Deployment
05_check_hpa.ps1
```

Para abrir o serviço no browser (opcional):

```bash
10_open_service.ps1
```

## Limpeza

```bash
06_cleanup.ps1
```
