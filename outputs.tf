output "url" {
  description = "Structurizr UI URL"
  value       = "https://${var.domain_name}"
}

output "kubernetes_namespace" {
  description = "Namespace Structurizr is deployed into"
  value       = kubernetes_namespace.structurizr.metadata[0].name
}

output "deployment_name" {
  description = "Kubernetes deployment name"
  value       = kubernetes_deployment.structurizr.metadata[0].name
}

output "service_name" {
  description = "Kubernetes service name"
  value       = kubernetes_service.structurizr.metadata[0].name
}

output "ingress_name" {
  description = "Kubernetes ingress name"
  value       = kubernetes_ingress_v1.structurizr.metadata[0].name
}
