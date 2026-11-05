🚀 Deploying Super Mario on AWS EKS using Terraform

Super Mario is a legendary game we all cherish! In this project, we will deploy Super Mario on Amazon EKS (Elastic Kubernetes Service) using Terraform and manage infrastructure with AWS resources.

📌 Project Overview
This project provisions an EKS cluster on AWS and deploys the Super Mario game using Terraform and Kubernetes manifests. The deployment includes:

✅ Amazon EKS Cluster (v1.29) with latest features

✅ Terraform Infrastructure as Code (v1.8+)

✅ Kubernetes Deployment & Service with best practices

✅ AWS S3 Backend for Terraform state management

✅ IAM roles & policies with least-privilege access

✅ CloudWatch logging and monitoring

✅ Horizontal Pod Autoscaling for automatic scaling

✅ Network policies for enhanced security

✅ ServiceMonitor for Prometheus integration

✅ AWS Load Balancer Controller support

✅ Health checks and rolling updates

Kubernetes Resources

Replicas: 3 pods with auto-scaling up to 10

Resources: CPU requests 100m, limits 500m; Memory requests 128Mi, limits 512Mi

Health Checks: Liveness, readiness, and startup probes

Security: Security contexts and capability dropping

Monitoring & Observability

CloudWatch: 14-day log retention

Prometheus: Ready for metrics collection

HPA: CPU and memory-based scaling

Network Policies: Traffic control and security

Cost Optimization

On-Demand Instances: Predictable pricing

Auto Scaling: Scale down during low traffic

Resource Limits: Prevent resource over-allocation

Log Retention: 14-day retention to manage storage costs
