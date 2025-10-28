# ----------------------
# Data source for EKS auth
# ----------------------
data "aws_eks_cluster_auth" "eks" {
  name = var.cluster_name
}

# ----------------------
# Modules
# ----------------------
module "vpc" {
  source       = "./modules/vpc"
  project_name = var.cluster_name
  
}

module "iam" {
  source       = "./modules/IAM"
  cluster_name = var.cluster_name
}

module "eks" {
  source             = "./modules/eks-cluster"
  cluster_name       = var.cluster_name
  cluster_role_arn   = module.iam.cluster_role_arn
  node_role_arn      = module.iam.node_role_arn
  public_subnet_ids  = module.vpc.public_subnet_ids
  private_subnet_ids = module.vpc.private_subnet_ids
  depends_on         = [module.iam , module.vpc]
}

module "alb_controller" {
  source                = "./modules/alb-controller"
  cluster_name          = var.cluster_name
  service_account_name  = "aws-load-balancer-controller"
  namespace             = "kube-system"
  oidc_provider_url   = module.eks.oidc_provider_url
  oidc_provider_arn   = module.eks.oidc_provider_arn
  tags                  = var.tags
  # Ensure VPC and EKS exist first
  depends_on = [
    module.vpc,
    module.eks
  ]
}

module "dynamodb_role" {
  source          = "./modules/dynamodb-role"
  cluster_name = var.cluster_name
  dynamodb_table_arn = var.dynamodb_table_arn
  oidc_provider_arn  = module.eks.oidc_provider_arn
  oidc_provider_url  = module.eks.oidc_provider_url
  
    # Must be created after EKS cluster and IAM OIDC provider
  depends_on = [module.eks]
}