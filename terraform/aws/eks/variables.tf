variable "cluster_name" {
  description = "Nome do cluster EKS"
  type        = string
  default     = "devops-task-manager-eks"
}

variable "instance_types" {
  description = "Tipos de instancia dos worker nodes"
  type        = list(string)
  default     = ["m7i-flex.large"]
}

variable "node_desired_size" {
  description = "Quantidade desejada de worker nodes"
  type        = number
  default     = 1
}

variable "node_min_size" {
  description = "Quantidade minima de worker nodes"
  type        = number
  default     = 1
}

variable "node_max_size" {
  description = "Quantidade maxima de worker nodes"
  type        = number
  default     = 3
}

variable "node_disk_size" {
  description = "Tamanho do disco dos nodes em GiB"
  type        = number
  default     = 20
}

variable "admin_public_cidr" {
  description = "CIDR publico autorizado a acessar a API do EKS"
  type        = string
}

variable "cluster_version" {
  description = "Versao do Kubernetes utilizada pelo EKS"
  type        = string
  default     = "1.36"
}
