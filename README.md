# Pipeline CI/CD Completo - Proyecto Final DevOps

Este repositorio contiene una API simple en Python/Flask junto con la automatizacion necesaria para construirla, analizarla, desplegarla en Kubernetes y monitorearla.

## Arquitectura y herramientas
- App: Python 3.12 + Flask + Gunicorn + prometheus-client.
- Contenedores: Docker (build multi-stage con usuario no-root appuser).
- IaC: Terraform con modulo propio (modules/k8s_cluster) para crear namespace y ResourceQuota.
- Orquestacion: Kubernetes (Deployment, Service, Ingress, HPA).
- CI/CD y seguridad: GitHub Actions con pytest, SAST (bandit), escaneo de imagen (trivy), push a GHCR, validacion Terraform, despliegue en kind y DAST (OWASP ZAP).
- Monitoreo: Prometheus (scrape de /metrics) y dashboard base de Grafana.
- FinOps: requests/limits ajustados, ResourceQuota por entorno, HPA con minReplicas 1 y escalado a 0 para apagar entornos de prueba.

## Ejecucion local (Windows / PowerShell)
1. Build y cluster:
   docker build -t api-devops-pf:1.0.0 ./app
   kind create cluster --name pf-devops
   kind load docker-image api-devops-pf:1.0.0 --name pf-devops

2. Terraform:
   cd terraform
   terraform init
   terraform apply -auto-approve -var="kubeconfig_path=$env:USERPROFILE\.kube\config"
   cd ..

3. Kubernetes:
   kubectl apply -f k8s/
   kubectl get all,ingress,hpa,resourcequota -n pf-app

## Validacion y monitoreo
kubectl port-forward svc/api-devops-pf-svc 8080:80 -n pf-app
curl.exe http://localhost:8080/
curl.exe http://localhost:8080/health
curl.exe http://localhost:8080/metrics | Select-String "app_requests_total"

## Optimizacion de costos (FinOps)
kubectl scale deployment api-devops-pf --replicas=0 -n pf-app

## Evidencias
Las capturas de ejecucion se encuentran en docs/evidencias/.
