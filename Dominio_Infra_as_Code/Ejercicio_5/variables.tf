variable "region" {
	description = "Region de AWS donde se desplegan los recursos" # no es necesaria esta descripcion
	type = string
	default = "us-east-1"
}

variable "vpc_cidr" {
	description = "Rango de red para la VPC"
	type = string
	default = "172.16.0.0/16"
}

variable "subnet_cidr" {
	description = "Rango de red para subred"
	type = string
	default = "172.16.1.0/24"
}

variable "az" {
	description = "Zona de disponibilidad"
	type = string
	default = "us-east-1a"
}

variable "instance_name" {
  description = "Nombre de la instancia"
  type = string
  default = "ec2-instance-web01"
}

variable "instance_type" {
	description = "Tipo de instancia EC2"
	type = string
	default = "t3.micro"
}

variable "ami_id" {
	description = "ID de la AMI para la instancia"
	type = string
	default = "ami-098e39bafa7e7303d"
}

variable "key_name" {
	description = "Nombre del Key Pair"
	type = string
	default = "vockey"
}

variable "key_file_path" {
  description = "Ruta al archivo .pem"
  type = string
  default = "labsuser.pem"
}
