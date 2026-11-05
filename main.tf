#IAM Role for EKS CLuster
data "aws_iam_policy_document" "assume_role" {
    statement {
      effect = "Allow"
      principals {
        type = "Service"
        identifiers = ["eks.amazonaws.com"]
      }
      actions = ["sts:AssumeRole"]
    }
  
}

resource "aws_iam_role" "eks_cluster_role" {
  name = "eks-cluster-cloud"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
  tags = {
    Project = var.project_name
    Environment = var.environment
    ManagedBy = "Terraform"
  }
}

resource "aws_iam_role_policy_attachment" "eks_cluster_policy" {
    policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
    role = aws_iam_role.eks_cluster_role.name
  
}

resource "aws_iam_role_policy_attachment" "eks_service_policy" {
    policy_arn = "arn:aws:iam::aws:policy/AmazonEKSServicePolicy"
    role = aws_iam_role.eks_cluster_role.name
  
}

#Get VPC data
data "aws_vpc" "default" {
  default = true
}

