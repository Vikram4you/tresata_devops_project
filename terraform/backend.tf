terraform {
  backend "s3" {
    bucket         = "tresata_state_$var.environment"
    key            = "assessment/eks/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tresata_dynamo_lock_$var.environment"
    encrypt        = true
  }
}