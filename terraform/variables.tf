variable "aws_region" { type = string; default = "us-east-1" }
variable "environment" { type = string; default = "dev" }
variable "cluster_name" { type = string; default = "assessment-eks" }
variable "node_group_capacity" { type = number; default = 2 }
variable "public_key_path" { type = string; default = "~/.ssh/id_rsa.pub" }
variable "create_eks" { type = bool; default = true }