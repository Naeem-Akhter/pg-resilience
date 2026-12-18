output "context_name" {
  description = "kubectl context for the local cluster."
  value       = module.kind.context_name
}
