resource "aws_eks_node_group" "workers" {
  cluster_name    = aws_eks_cluster.this.name
  node_group_name = "${var.cluster_name}-ng"
  node_role_arn   = aws_iam_role.eks_node_role.arn
  subnet_ids      = var.private_subnets
  scaling_config {
    desired_size = var.node_group_capacity
    max_size     = var.node_group_capacity + 1
    min_size     = 1
  }
  remote_access {
    ec2_ssh_key = basename(var.public_key_path)
  }
  instance_types = ["t3.medium"]
  ami_type = "AL2_x86_64"
}