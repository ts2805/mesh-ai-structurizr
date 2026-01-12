variable "name" {
  description = "Base name for resources"
  type        = string
}

variable "environment" {
  description = "Environment name (e.g. platform, migration)"
  type        = string
}

variable "region" {
  description = "AWS region"
  type        = string
}

variable "eks_cluster_name" {
  description = "Existing EKS cluster name"
  type        = string
}

variable "kubernetes_namespace" {
  description = "Namespace for Structurizr"
  type        = string
  default     = "structurizr"
}

variable "domain_name" {
  description = "DNS name for Structurizr"
  type        = string
}

variable "alb_certificate_arn" {
  description = "ACM cert ARN for ALB ingress"
  type        = string
}

variable "structurizr_image" {
  description = "Structurizr Docker image"
  type        = string
  default     = "structurizr/onpremises:latest"
}

variable "tags" {
  description = "Extra AWS tags"
  type        = map(string)
  default     = {}
}
