output "endpoint" {
  description = "Kubernetes API server URL."
  value       = kind_cluster.this.endpoint
}

output "cluster_ca_certificate" {
  description = "Kubernetes cluster CA certificate."
  value       = kind_cluster.this.cluster_ca_certificate
}

output "client_certificate" {
  description = "Kubernetes client certificate."
  value       = kind_cluster.this.client_certificate
}

output "client_key" {
  description = "Kubernetes client key."
  value       = kind_cluster.this.client_key
  sensitive   = true
}

output "kubeconfig_path" {
  description = "Path to the kubeconfig file for the kind cluster."
  value       = kind_cluster.this.kubeconfig_path
}

output "context_name" {
  description = "Kubernetes context name for the kind cluster."
  value       = kind_cluster.this.context_name
}
