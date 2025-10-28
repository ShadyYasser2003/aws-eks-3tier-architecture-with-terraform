# ----------------------
# IAM Policy for ALB Controller (يبقى كما هو)
# ----------------------
resource "aws_iam_policy" "alb_policy" {
  name   = "${var.cluster_name}-ALBControllerIAMPolicy"
  policy = file("${path.module}/iam_policy_alb.json")
  tags   = var.tags
}

# ----------------------------------------------------
# IAM Role Assume Role Policy Document (Standard OIDC)
# ----------------------------------------------------
data "aws_iam_policy_document" "alb_assume_role_modified" {
  statement {
    actions = ["sts:AssumeRoleWithWebIdentity"]
    effect  = "Allow"

    # 🔑 إضافة شرطين StringEquals
    condition {
      test     = "StringEquals"

      # الشرط الأول: الجمهور (Audience) يجب أن يكون sts.amazonaws.com
      # (المفتاح هو OIDC Provider URL بدون https://)
      variable = "${replace(var.oidc_provider_url, "https://", "")}:aud"
      values   = ["sts.amazonaws.com"]
    }
    
    condition {
      test     = "StringEquals"

      # الشرط الثاني: الموضوع (Subject) يجب أن يكون Service Account
      # (المفتاح هو OIDC Provider URL بدون https://)
      variable = "${replace(var.oidc_provider_url, "https://", "")}:sub"
      # القيمة يجب أن تطابق: system:serviceaccount:NAMESPACE:SERVICEACCOUNT_NAME
      values   = ["system:serviceaccount:${var.namespace}:${var.service_account_name}"] 
      # ملاحظة: ServiceAccount لـ ALB Controller هو عادةً "aws-load-balancer-controller" والـ Namespace هو "kube-system"
    }

    principals {
      type        = "Federated"
      # الموثوق به هو OIDC Provider ARN
      identifiers = [var.oidc_provider_arn]
    }
  }
}

# ----------------------
# IAM Role for ALB Controller Service Account
# ----------------------
resource "aws_iam_role" "alb_sa_role" {
  name               = "${var.cluster_name}-LoadBalancerControllerRole"
  assume_role_policy = data.aws_iam_policy_document.alb_assume_role_modified.json
  tags               = var.tags
}

# ----------------------
# Attachment of ALB Policy to the Role
# ----------------------
resource "aws_iam_role_policy_attachment" "alb_policy_attach" {
  role       = aws_iam_role.alb_sa_role.name
  policy_arn = aws_iam_policy.alb_policy.arn
}