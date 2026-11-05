# cluster configuration
cluster_name = "EKS_CLOUD"
aws_region = "us-east-1"
eks_version = "1.29"

# node group configuration
node_group_name = "Node-cloud"
instance_types = [ "t3.medium" ]
desired_size = 2
max_size = 4
min_size = 1

#secuirity configuration

ssh_key_name = "eks-key"

#environment configuration
environment = "production"
project_name = "Super Mario EKS Deployment"

# Logging Configuration

enable_logging = true
log_retention_days = 14