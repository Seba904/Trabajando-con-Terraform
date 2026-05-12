# Crear VPC

resource "aws_vpc" "Ejercicio4_vpc" {
	cidr_block = var.vpc_cidr
	enable_dns_hostnames = true

	tags = {
		Name = "test-terraform-vpc"
	}
}

# Crear Subnet

resource "aws_subnet" "Ejercicio4_subnet" {
	vpc_id = aws_vpc.Ejercicio4_vpc.id
	cidr_block = var.subnet_cidr
	availability_zone = var.az

	tags = {
		Name = "test-terraform-subnet"
	}
}

# Internal Gateway

resource "aws_internet_gateway" "Ejercicio4_igw" {
	vpc_id = aws_vpc.Ejercicio4_vpc.id

	tags = {
		Name = "test-terraform-ig"
	}
}

# Crear Tabla de Ruta

resource "aws_route_table" "Ejercicio4_rt" {
	vpc_id = aws_vpc.Ejercicio4_vpc.id

	route {
		cidr_block = "0.0.0.0/0"
		gateway_id = aws_internet_gateway.Ejercicio4_igw.id
	}

	tags = {
		Name = "test-terraform-rt"
	}
}

# Route Table Association

resource "aws_route_table_association" "Ejercicio4_rt_assoc" {
	subnet_id = aws_subnet.Ejercicio4_subnet.id
	route_table_id = aws_route_table.Ejercicio4_rt.id
}

# Security Group

resource "aws_security_group" "Ejercicio4_sg" {
	name = "Ejercicio4_sg"
	description = "Allow SSH"
  vpc_id = aws_vpc.Ejercicio4_vpc.id

	ingress {					# regla de entrada
		description = "SSH"
		from_port = 22
		to_port = 22
		protocol = "tcp"
		cidr_blocks = ["0.0.0.0/0"]
	}

	egress {					# regla de salida
		description = "Allow all outbound"	# descripcion de lo que hace
		from_port = 0				# define rango de puertos
		to_port = 0				# el 0 es por convencion
		protocol = "-1"				# -1 todos los protocolos
		cidr_blocks = ["0.0.0.0/0"]		# cualquier destino
	}
}
