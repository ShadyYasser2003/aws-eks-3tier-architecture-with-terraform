
resource "aws_iam_role" "dynamodb_irsa_role" {
  name = "${var.cluster_name}-dynamoRole"

  # 🔑 التأكد من أن OIDC Provider ARN هو المصدر (Federated)
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          # يجب أن يمرر هنا OIDC Provider ARN
          Federated = var.oidc_provider_arn 
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          StringEquals = {
            # 1. شرط الجمهور (Audience)
            # نستخدم دالة replace لإزالة "https://" لتطابق مفتاح الشرط
            "${replace(var.oidc_provider_url, "https://", "")}:aud" = "sts.amazonaws.com"
            
            # 2. شرط الموضوع (Subject) - حساب الخدمة المحدد
            "${replace(var.oidc_provider_url, "https://", "")}:sub" = "system:serviceaccount:${var.namespace}:${var.service_account_name}"
          }
        }
      }
    ]
  })
}

resource "aws_iam_policy" "dynamodb_policy" {
  name        = "${var.cluster_name}-dynamodb-policy"
  description = "Allows access to DynamoDB table Votes"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "dynamodb:*",
        ]
        Resource = var.dynamodb_table_arn
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "attach_dynamodb_policy" {
  role       = aws_iam_role.dynamodb_irsa_role.name
  policy_arn = aws_iam_policy.dynamodb_policy.arn
}

