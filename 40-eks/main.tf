module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = "${var.project}-${var.environment}"
  kubernetes_version = "1.34"

  addons = {
    coredns                = {}
    eks-pod-identity-agent = {
      before_compute = true
    }
    kube-proxy = {}
    vpc-cni = {
      before_compute = true
    }
    metrics-server = {}
  }

  # Cluster access
  endpoint_public_access                   = true
  enable_cluster_creator_admin_permissions = true

  # Networking
  vpc_id                   = local.vpc_id
  subnet_ids               = local.private_subnet_ids
  control_plane_subnet_ids = local.private_subnet_ids

 create_node_security_group = false
node_security_group_id     = local.eks_node_sg_id

create_security_group = false
security_group_id     = local.eks_control_plane_sg_id

  # EKS managed node groups
  eks_managed_node_groups = {
    blue = {
      ami_type       = "AL2023_x86_64_STANDARD"
      instance_types = ["t3.medium"]

      iam_role_additional_policies = {
        amazonEBS = "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy"
        amazonEFS  = "arn:aws:iam::aws:policy/service-role/AmazonEFSCSIDriverPolicy"
      }

      min_size     = 2
      max_size     = 10
      desired_size = 2
    }
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}"
    }
  )
}