variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"  
}

variable "cluster_name" {
  description = "EKS Cluster name"
  type        = string
  default     = "vote-eks-cluster"
}

variable "dynamodb_table_name" {
  description = "DynamoDB table name used by backend"
  type        = string
  default     = "Votes"
}

variable "tags" {
  description = "Tags to assign to all resources"
  type        = map(string)
  default = {
    Environment = "dev"
    Project     = "vote-app"
  }
}
variable "dynamodb_table_arn" {
  description = "ARN of the DynamoDB table"
  type        = string
  default     = "arn:aws:dynamodb:us-east-1:529088275461:table/Votes"
  
}