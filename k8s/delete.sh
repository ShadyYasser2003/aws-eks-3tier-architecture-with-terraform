#!/bin/bash

# -----------------------------
# Configuration Variables
# يجب تعديل هذا المسار ليتطابق مع مسار مجلد Terraform لديك
# Adjust this path to match your Terraform root folder
# -----------------------------
TERRAFORM_DIR="./terraform"
SERVICE_ACCOUNT_YAML="./aws-lb-controller-sa.yaml"
NAMESPACE="kube-system"
HELM_RELEASE_NAME="aws-load-balancer-controller"

echo "Starting cleanup process for AWS Load Balancer Controller..."
echo "--------------------------------------------------------"

# 1. Uninstall the Helm chart
echo "1. Uninstalling Helm release: $HELM_RELEASE_NAME..."
helm uninstall $HELM_RELEASE_NAME -n $NAMESPACE

if [ $? -eq 0 ]; then
    echo "✅ Helm release uninstalled successfully."
else
    echo "⚠️ Helm uninstall may have failed or release was not found. Continuing cleanup."
fi

# 2. Delete the Kubernetes ServiceAccount (SA)
# The ServiceAccount holds the critical link (role-arn annotation) to the IAM role.
# We fetch the name of the SA from the YAML file created earlier, or use the known name.
SA_NAME="aws-load-balancer-controller"
echo "2. Deleting Kubernetes ServiceAccount: $SA_NAME in namespace $NAMESPACE..."
kubectl delete sa $SA_NAME -n $NAMESPACE

if [ $? -eq 0 ]; then
    echo "✅ ServiceAccount deleted successfully."
else
    echo "⚠️ ServiceAccount deletion failed or SA was not found. Continuing cleanup."
fi


# 3. Clean up the local YAML file
if [ -f "$SERVICE_ACCOUNT_YAML" ]; then
    echo "3. Deleting local ServiceAccount file: $SERVICE_ACCOUNT_YAML"
    rm -f $SERVICE_ACCOUNT_YAML
    echo "✅ Local file removed."
else
    echo "3. Local ServiceAccount file ($SERVICE_ACCOUNT_YAML) not found. Skipping removal."
fi

echo "--------------------------------------------------------"
echo "Cleanup complete. You can now safely run 'terraform destroy' to remove EKS and IAM resources."
