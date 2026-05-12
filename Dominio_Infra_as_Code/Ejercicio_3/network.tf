# Crear VPC

resource "aws_vpc" "Ejercicio3_vpc" {
	cidr_block = "172.16.0.0/16"
	enable_dns_hostnames = true

	tags = {
		Name = "test-terraform-vpc"
	}
}

# Crear Subnet

resource "aws_subnet" "Ejercicio3_subnet" {
	vpc_id = aws_vpc.Ejercicio3_vpc.id
	cidr_block = "172.16.1.0/24"
	availability_zone = "us-east-1a"

	tags = {
		Name = "test-terraform-subnet"
	}
}

# Internal Gateway

resource "aws_internet_gateway" "Ejercicio3_igw" {
	vpc_id = aws_vpc.Ejercicio3_vpc.id

	tags = {
		Name = "test-terraform-ig"
	}
}

# Crear Tabla de Ruta

resource "aws_route_table" "Ejercicio3_rt" {
	vpc_id = aws_vpc.Ejercicio3_vpc.id

	route {
		cidr_block = "0.0.0.0/0"
		gateway_id = aws_internet_gateway.Ejercicio3_igw.id
	}

	tags = {
		Name = "test-terraform-rt"
	}
}

# Route Table Association

resource "aws_route_table_association" "Ejercicio3_rt_assoc" {
	subnet_id = aws_subnet.Ejercicio3_subnet.id
	route_table_id = aws_route_table.Ejercicio3_rt.id
}

# Security Group

resource "aws_security_group" "Ejercicio3_sg" {
	name = "Ejercicio3_sg"
	description = "Allow SSH"
  vpc_id = aws_vpc.Ejercicio3_vpc.id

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
