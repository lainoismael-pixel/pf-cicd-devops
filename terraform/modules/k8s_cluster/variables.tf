variable "namespace" {
  type        = string
  description = "Namespace donde se despliega la app"
}

variable "environment" {
  type        = string
  description = "Entorno (dev, staging, prod)"
}

variable "cpu_limit" {
  type    = string
  default = "1"
}

variable "memory_limit" {
  type    = string
  default = "1Gi"
}
