#!/bin/bash

# -----------------------------
# Fetch Terraform outputs
# -----------------------------
TERRAFORM_DIR="/home/shady_yasser/DevOps\ projects/3-tier_web_project_with_mongodb/terraform"  # adjust path to your Terraform root folder

CLUSTER_NAME=$(terraform -chdir=$TERRAFORM_DIR output -raw eks_cluster_name)
REGION=$(terraform -chdir=$TERRAFORM_DIR output -raw region)
VPC_ID=$(terraform -chdir=$TERRAFORM_DIR output -raw vpc_id)
IAM_ROLE_ARN=$(terraform -chdir=$TERRAFORM_DIR output -raw alb_controller_role_arn)

SERVICE_ACCOUNT_YAML="./aws-lb-controller-sa.yaml"
NAMESPACE="kube-system"

# -----------------------------
# Step 1: Create ServiceAccount YAML
# -----------------------------
cat <<EOF > $SERVICE_ACCOUNT_YAML
apiVersion: v1
kind: ServiceAccount
metadata:
  name: aws-load-balancer-controller
  namespace: $NAMESPACE
  labels:
    app.kubernetes.io/name: aws-load-balancer-controller
    app.kubernetes.io/managed-by: Helm
  annotations:
    eks.amazonaws.com/role-arn: $IAM_ROLE_ARN
    meta.helm.sh/release-name: aws-load-balancer-controller
    meta.helm.sh/release-namespace: $NAMESPACE
EOF

# Apply ServiceAccount
kubectl apply -f $SERVICE_ACCOUNT_YAML

# -----------------------------
# Step 2: Install Helm chart
# -----------------------------
helm repo add eks https://aws.github.io/eks-charts
helm repo update

helm upgrade --install aws-load-balancer-controller eks/aws-load-balancer-controller \
  -n $NAMESPACE \
  --set clusterName=$CLUSTER_NAME \
  --set serviceAccount.create=false \
  --set serviceAccount.name=aws-load-balancer-controller \
  --set region=$REGION \
  --set vpcId=$VPC_ID


# to uninstall this chart, use:
# helm uninstall aws-load-balancer-controller -n kube-system