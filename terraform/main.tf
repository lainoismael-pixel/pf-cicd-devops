terraform {
  required_version = ">= 1.6.0"
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.31"
    }
  }
}

provider "kubernetes" {
  config_path = var.kubeconfig_path
}

module "app_env" {
  source       = "./modules/k8s_cluster"
  namespace    = var.namespace
  environment  = var.environment
  cpu_limit    = "2"
  memory_limit = "2Gi"
}
