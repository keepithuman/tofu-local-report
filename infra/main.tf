terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

variable "report_name" {
  description = "Name for the report"
  type        = string
  default     = "network-audit"
}

variable "environment" {
  description = "Target environment"
  type        = string
  default     = "dev"
}

variable "device_count" {
  description = "Number of devices in scope"
  type        = number
  default     = 1
}

resource "local_file" "report" {
  content  = jsonencode({
    report_name = var.report_name
    environment = var.environment
    device_count = var.device_count
    generated_at = timestamp()
    status       = "generated"
  })
  filename = "${path.module}/output/${var.report_name}-${var.environment}.json"
}

output "report_path" {
  description = "Path to the generated report file"
  value       = local_file.report.filename
}

output "report_content" {
  description = "Content of the generated report"
  value       = local_file.report.content
}
