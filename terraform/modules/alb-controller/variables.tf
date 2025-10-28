variable "cluster_name" {
  description = "Name of the EKS cluster"
}

variable "namespace" {
  description = "Namespace where ALB Controller ServiceAccount exists"
  default     = "kube-system"
}

variable "service_account_name" {
  description = "Name of the ServiceAccount for ALB Controller"
  default     = "aws-load-balancer-controller"
}

variable "tags" {
  description = "Tags to attach to resources"
  type        = map(string)
  default     = {}
}
variable "oidc_provider_url" {
  description = "The URL of the OIDC provider for the EKS cluster"
  type        = string
}

variable "oidc_provider_arn" {
  description = "The ARN of the OIDC provider for the EKS cluster"
  type        = string
}