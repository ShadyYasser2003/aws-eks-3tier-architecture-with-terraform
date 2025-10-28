variable "cluster_name" { type = string }
variable "cluster_role_arn" { type = string }
variable "node_role_arn" { type = string }
variable "public_subnet_ids" { type = list(string) }
variable "private_subnet_ids" { type = list(string) }

variable "cluster_version" {
  type    = string
  default = "1.29"
}

variable "instance_types" {
  type    = list(string)
  default = ["t3.medium"]
}
variable "desired_capacity" {
  type    = number
  default = 1
}
variable "min_size" {
  type    = number
  default = 1
}
variable "max_size" {
  type    = number
  default = 3
}

variable "oidc_thumbprint" {
  description = "Thumbprint of the OIDC provider for EKS"
  type        = string
  default     = "9e99a48a9960b14926bb7f3b02e22da2b0ab7280"
}
variable "tags" {
  description = "Tags to attach to resources"
  type        = map(string)
  default     = {}
}
