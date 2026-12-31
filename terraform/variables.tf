variable "kubeconfig_path" {
  type    = string
  default = "~/.kube/config"
}

variable "environment" {
  type    = string
  default = "staging"
}

variable "namespace" {
  type    = string
  default = "pf-app"
}
