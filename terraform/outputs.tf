############## ALB Controller script needed ##############
output "cluster_name" {
  value = module.eks.eks_cluster_name
}
output "region" {
  value = var.aws_region
}

output "vpc_id" {
  value = module.vpc.vpc_id
}
output "alb_controller_role_arn" {
  value = module.alb_controller.alb_controller_role_arn
}
#################################################################
output "dynamodb_role_arn" {
  value = module.dynamodb_role.dynamodb_irsa_role_arn
}
output "cluster_role_arn" {
  value = module.iam.cluster_role_arn
}
output "node_role_arn" {
  value = module.iam.node_role_arn
}
output "eks_cluster_name" {
  value = module.eks.eks_cluster_name
}

output "eks_cluster_arn" {
  value = module.eks.eks_cluster_arn
}

output "eks_node_group_name" {
  value = module.eks.eks_node_group_name
}

output "eks_node_group_arn" {
  value = module.eks.eks_node_group_arn
}
output "oidc_provider_url" {
  value = module.eks.oidc_provider_url
  
}