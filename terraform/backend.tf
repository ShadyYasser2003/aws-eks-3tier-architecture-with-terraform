terraform {
  backend "s3" {
    bucket = "shady-terraform2"    # اسم الـ S3 bucket اللي هيحفظ state
    key    = "terraform/eks-project/terraform.tfstate" # مسار ملف الstate داخل البكت
    region = "us-east-1"              # المنطقة اللي فيها الـ S3 bucket
  }


}
