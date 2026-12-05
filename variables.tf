# ------------------------------------------------------------------------------
# VARIABLES & LOCALS
# ------------------------------------------------------------------------------
variable "aws_region" {
  type        = string
  default     = "us-west-2"
  description = "Región de AWS donde se desplegará la infraestructura"
}

variable "cluster_name" {
  type        = string
  default     = "comunidad-aws-ecuador"
  description = "Nombre del clúster EKS y prefijo de recursos"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "Bloque CIDR principal para la VPC"
}

data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  # Usamos las 2 primeras AZs disponibles en la región
  azs = slice(data.aws_availability_zones.available.names, 0, 2)
}