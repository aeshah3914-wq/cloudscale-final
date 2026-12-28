variable "subscription_id" {
  type        = string
  description = "Azure subscription ID (az account show --query id -o tsv)"
}

variable "student_name" {
  type        = string
  description = "Short name, lowercase English letters only (used in resource names)"
  validation {
    condition     = can(regex("^[a-z]{3,20}$", var.student_name))
    error_message = "Use 3-20 lowercase letters, no spaces."
  }
}

variable "student_full_name" {
  type        = string
  description = "Value of the StudentName tag"
}

variable "location" {
  type        = string
  description = "A region your subscription allows, e.g. italynorth"
}

variable "vm_size" {
  type        = string
  description = "AKS node size required by the handout"
  default     = "Standard_B2s"
}

variable "github_oidc_prefix" {
  type        = string
  description = "Start of the OIDC subject, e.g. repo:owner@111/repo@222 (or repo:owner/repo for old-format repos)"
}
