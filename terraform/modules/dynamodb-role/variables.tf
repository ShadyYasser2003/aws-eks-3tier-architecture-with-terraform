# terraform/modules/dynamodb-role/variables.tf

variable "cluster_name" {
  description = "اسم الكلاستر"
  type        = string
}

variable "namespace" {
  description = "Namespace الخاص بالـ ServiceAccount"
  type        = string
  default     = "default"
}

variable "service_account_name" {
  description = "اسم الـ ServiceAccount"
  type        = string
  default     = "dynamodb-sa"
}

variable "dynamodb_table_arn" {
  description = "ARN الخاص بجدول DynamoDB"
  type        = string
}

variable "oidc_provider_arn" {
  description = "ARN الخاص بـ OIDC Provider"
  type        = string
}

variable "oidc_provider_url" {
  description = "URL الخاص بـ OIDC Provider"
  type        = string
}
