locals { env = var.environment }

module "vpc" {
  source = "./modules/vpc"
  name   = "${var.cluster_name}-vpc-${local.env}"
  cidr   = "10.10.0.0/16"
}

module "eks" {
  source             = "./modules/eks"
  cluster_name       = var.cluster_name
  aws_region         = var.aws_region
  vpc_id             = module.vpc.vpc_id
  public_subnets     = module.vpc.public_subnets
  private_subnets    = module.vpc.private_subnets
  node_group_capacity = var.node_group_capacity
  public_key_path = var.public_key_path
}