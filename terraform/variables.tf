variable "cluster_name" {
  type    = string
  default = "aks-enterprise-prod"
}

variable "location" {
  type    = string
  default = "centralindia"
}

variable "kubernetes_version" {
  type    = string
  default = "1.29"
}

variable "subnet_id" {
  type        = string
  description = "Private subnet ID for AKS nodes."
}
