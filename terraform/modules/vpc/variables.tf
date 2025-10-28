# terraform/modules/vpc/variables.tf

variable "project_name" {
  description = "اسم المشروع لاستخدامه في الـ tags"
  type        = string
  default     = "vote-project"
  
}

variable "vpc_cidr" {
  description = "نطاق الـ CIDR الخاص بالـ VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "قائمة CIDRs للـ public subnets"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "قائمة CIDRs للـ private subnets"
  type        = list(string)
  default     = ["10.0.3.0/24", "10.0.4.0/24"]
}

variable "azs" {
  description = "قائمة مناطق التوافر داخل region"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}
