terraform {
  backend "s3" {
    bucket = "shady-terraform2"   
    key    = "terraform/eks-project/terraform.tfstate" 
    region = "us-east-1"    
    encrypt = true
    dynamodb_table = "terraform-locks"
    
  }


}
