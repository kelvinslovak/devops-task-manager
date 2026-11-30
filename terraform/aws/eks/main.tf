# Control Plane do Kubernetes
resource "aws_eks_cluster" "main" {
  name    = var.cluster_name
  version = var.cluster_version

  role_arn = data.terraform_remote_state.iam.outputs.eks_cluster_role_arn

  access_config {
    authentication_mode                         = "API"
    bootstrap_cluster_creator_admin_permissions = true
  }

  vpc_config {
    subnet_ids = data.terraform_remote_state.network.outputs.public_subnet_ids

    endpoint_private_access = true
    endpoint_public_access  = true
    public_access_cidrs     = [var.admin_public_cidr]
  }

  upgrade_policy {
    support_type = "STANDARD"
  }

  tags = {
    Name = var.cluster_name
  }
}

# Managed Node Group
resource "aws_eks_node_group" "main" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "${var.cluster_name}-nodes"
  version         = aws_eks_cluster.main.version

  node_role_arn = data.terraform_remote_state.iam.outputs.eks_nodes_role_arn

  subnet_ids = data.terraform_remote_state.network.outputs.public_subnet_ids

  instance_types = var.instance_types
  capacity_type  = "ON_DEMAND"
  ami_type       = "AL2023_x86_64_STANDARD"
  disk_size      = var.node_disk_size

  scaling_config {
    desired_size = var.node_desired_size
    min_size     = var.node_min_size
    max_size     = var.node_max_size
  }

  update_config {
    max_unavailable = 1
  }

  tags = {
    Name = "${var.cluster_name}-nodes"
  }
}
