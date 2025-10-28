# terraform/modules/dynamodb-role/outputs.tf

output "dynamodb_irsa_role_arn" {
  description = "ARN الخاص بـ IAM Role المستخدم للوصول إلى DynamoDB"
  value       = aws_iam_role.dynamodb_irsa_role.arn
}
output "dynamodb_irsa_role_name" {
  description = "اسم IAM Role المستخدم للوصول إلى DynamoDB"
  value       = aws_iam_role.dynamodb_irsa_role.name
}
