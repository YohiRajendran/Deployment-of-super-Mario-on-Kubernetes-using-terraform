variable "cluster_name" {
  description = "Name of the EKS Cluster"
  type        = string
  default     = "EKS_CLOUD"
}

variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "eks_version" {
  description = "EKS kubernetes version"
  type        = string
  default     = "1.36"

}

variable "node_group_name" {
  description = "Name of the EKS node group"
  type        = string
  default     = "Node-cloud"

}

variable "instance_types" {
  description = "EC2 instance types for node group"
  type        = list(string)
  default     = ["t3.microm"]
}
variable "desired_size" {
  description = "Desired number of worker nodes"
  type        = number
  default     = 4
}

variable "max_size" {
  description = "Maximum number of worker nodes"
  type        = number
  default     = 5
}

variable "min_size" {
  description = "Minimum number of worker nodes"
  type        = number
  default     = 1
}

variable "disk_size" {
  description = "Disk size in GiB for worker nodes"
  type        = number
  default     = 30
}

variable "ssh_key_name" {
  description = "SSH key pair name for node access"
  type        = string
  default     = "devsec"
}

variable "environment" {
  description = "environment tag"
  type        = string
  default     = "production"

}
variable "project_name" {
  description = "project name for tagging"
  type        = string
  default     = "Super Mario EKS Deployment"
}

variable "enable_logging" {
  description = "Enable EKS control plane logging"
  type        = bool
  default     = true
}
variable "log_retention_days" {
  description = "CloudWatch log retention in days"
  type        = number
  default     = 14
}
ubuntu@ip-172-31-21-197:~/eks/Deployment-of-super-Mario-on-Kubernetes-using-terrafrm/EKS-TF$ cat terraform.tfvars
# cluster configuration
cluster_name = "EKS_CLOUD"
aws_region   = "us-east-1"
eks_version  = "1.36"

# node group configuration
node_group_name = "Node-cloud"
instance_types  = ["t3.micro"]
desired_size    = 4
max_size        = 5
min_size        = 1

#secuirity configuration

ssh_key_name = "devsec"

#environment configuration
environment  = "production"
project_name = "Super Mario EKS Deployment"

# Logging Configuration

enable_logging     = true
log_retention_days = 14
