output "eks_cluster_role_arn" {
  description = "ARN da IAM Role do cluster EKS"
  value       = aws_iam_role.eks_cluster.arn
}

output "eks_nodes_role_arn" {
  description = "ARN da IAM Role dos worker nodes"
  value       = aws_iam_role.eks_nodes.arn
}

output "ebs_csi_role_arn" {
  description = "ARN da IAM Role do EBS CSI Driver"
  value       = aws_iam_role.ebs_csi.arn
}
