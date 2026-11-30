output "vpc_id" {
  description = "ID da VPC obtido do state de rede"
  value       = data.terraform_remote_state.network.outputs.vpc_id
}

output "public_subnet_ids" {
  description = "Subnets publicas obtidas do state de rede"
  value       = data.terraform_remote_state.network.outputs.public_subnet_ids
}

output "eks_cluster_role_arn" {
  description = "ARN da Role do cluster obtido do state IAM"
  value       = data.terraform_remote_state.iam.outputs.eks_cluster_role_arn
}

output "eks_nodes_role_arn" {
  description = "ARN da Role dos nodes obtido do state IAM"
  value       = data.terraform_remote_state.iam.outputs.eks_nodes_role_arn
}


# Nome do cluster EKS
output "cluster_name" {
  description = "Nome do cluster EKS"
  value       = aws_eks_cluster.main.name
}

# Endpoint da API do Kubernetes
output "cluster_endpoint" {
  description = "Endpoint da API do Kubernetes"
  value       = aws_eks_cluster.main.endpoint
}

# Versao do Kubernetes
output "cluster_version" {
  description = "Versao do Kubernetes"
  value       = aws_eks_cluster.main.version
}

# ARN do cluster EKS
output "cluster_arn" {
  description = "ARN do cluster EKS"
  value       = aws_eks_cluster.main.arn
}

# Security Group do cluster
output "cluster_security_group_id" {
  description = "ID do Security Group do cluster EKS"
  value       = aws_eks_cluster.main.vpc_config[0].cluster_security_group_id
}

# Nome do Managed Node Group
output "node_group_name" {
  description = "Nome do Managed Node Group"
  value       = aws_eks_node_group.main.node_group_name
}

# Status do Managed Node Group
output "node_group_status" {
  description = "Status do Managed Node Group"
  value       = aws_eks_node_group.main.status
}
