output "context_name" {
  description = "kubectl context for the local cluster."
  value       = module.kind.context_name
}

output "node_count" {
  description = "Number of nodes in the local cluster."
  value       = length(data.kubernetes_nodes.all.nodes)
}
