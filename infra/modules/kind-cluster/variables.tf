variable "cluster_name" {
  description = "The name of the kind cluster."
  type        = string
  default     = "pg-resilience"
}

variable "worker_count" {
  description = "The number of worker nodes for the kind cluster."
  type        = number
  default     = 3

  validation {
    condition     = var.worker_count >= 1
    error_message = "The worker_count must be at least 1."
  }
}

variable "node_image" {
  description = "kindest/node image for all cluster nodes; sets the Kubernetes version."
  type        = string
  default     = "kindest/node:v1.37.0"
}
