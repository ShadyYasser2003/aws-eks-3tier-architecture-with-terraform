  output "alb_controller_role_arn" {
    description = "ARN of the IAM role for ALB Controller ServiceAccount"
    value       = aws_iam_role.alb_sa_role.arn
  }

  output "alb_policy_arn" {
    description = "ARN of the IAM policy for ALB Controller"
    value       = aws_iam_policy.alb_policy.arn
  }  
