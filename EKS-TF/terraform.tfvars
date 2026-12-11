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
