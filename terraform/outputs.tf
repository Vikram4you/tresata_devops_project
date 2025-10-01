output "cluster_name" {
  value = module.eks.cluster_name
  description = "EKS cluster name"
}

output "kubeconfig_command" {
  value = "aws eks update-kubeconfig --name ${module.eks.cluster_name} --region ${var.aws_region}"
}