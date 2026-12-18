# Consulta a versão padrão compatível do Pod Identity Agent
data "aws_eks_addon_version" "pod_identity" {
  addon_name         = "eks-pod-identity-agent"
  kubernetes_version = aws_eks_cluster.main.version
  most_recent        = false
}

# Instala o EKS Pod Identity Agent
resource "aws_eks_addon" "pod_identity" {
  cluster_name  = aws_eks_cluster.main.name
  addon_name    = "eks-pod-identity-agent"
  addon_version = data.aws_eks_addon_version.pod_identity.version

  depends_on = [
    aws_eks_node_group.main
  ]
}
