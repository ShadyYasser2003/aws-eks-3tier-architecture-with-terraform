output "eks_cluster_name" {
  value = aws_eks_cluster.this.name
}

output "eks_cluster_arn" {
  value = aws_eks_cluster.this.arn
}

output "eks_node_group_name" {
  value = aws_eks_node_group.default.node_group_name
}

output "eks_node_group_arn" {
  value = aws_eks_node_group.default.arn
}

# ===============================
# OIDC Provider Outputs
# ===============================
  

# Correct OIDC Provider URL
output "oidc_provider_url" {
  description = "URL of the EKS OIDC provider"
  value       = aws_eks_cluster.this.identity[0].oidc[0].issuer
}

# Correct OIDC Provider ARN
output "oidc_provider_arn" {
  description = "ARN of the IAM OIDC provider created for the EKS cluster"
  value       = aws_iam_openid_connect_provider.oidc_provider.arn
}

