variable "vpc_cidr" {
	description = "Rango de red para la VPC"
	type = string
}

variable "subnet_cidr" {
	description = "Rango de red para subred"
	type = string
}

variable "az" {
	description = "Zona de disponibilidad"
	type = string
}

variable "instance_name" {
  description = "Nombre de la instancia"
  type = string
}

variable "instance_type" {
	description = "Tipo de instancia EC2"
	type = string
}

variable "ami_id" {
	description = "ID de la AMI para la instancia"
	type = string
}

variable "key_name" {
	description = "Nombre del Key Pair"
	type = string
}

variable "key_file_path" {
  description = "Ruta al archivo .pem"
  type = string
}