resource "kubernetes_namespace" "app_ns" {
  metadata {
    name = var.namespace
    labels = {
      env        = var.environment
      managed_by = "terraform"
    }
  }
}

resource "kubernetes_resource_quota" "finops_quota" {
  metadata {
    name      = "quota-${var.environment}"
    namespace = kubernetes_namespace.app_ns.metadata[0].name
  }
  spec {
    hard = {
      "limits.cpu"    = var.cpu_limit
      "limits.memory" = var.memory_limit
    }
  }
}
