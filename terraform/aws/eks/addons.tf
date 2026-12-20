# Consulta a versão padrão compatível do Pod Identity Agent
data "aws_eks_addon_version" "pod_identity" {
  addon_name         = "eks-pod-identity-agent"
  kubernetes_version = var.cluster_version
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

# Consultar versão compatível do EBS CSI Driver
data "aws_eks_addon_version" "ebs_csi" {
  addon_name         = "aws-ebs-csi-driver"
  kubernetes_version = var.cluster_version
  most_recent        = false
}

# Instalar EBS CSI Driver
resource "aws_eks_addon" "ebs_csi" {
  cluster_name  = aws_eks_cluster.main.name
  addon_name    = "aws-ebs-csi-driver"
  addon_version = data.aws_eks_addon_version.ebs_csi.version

  pod_identity_association {
    service_account = "ebs-csi-controller-sa"
    role_arn        = data.terraform_remote_state.iam.outputs.ebs_csi_role_arn
  }

  depends_on = [
    aws_eks_addon.pod_identity
  ]
}
