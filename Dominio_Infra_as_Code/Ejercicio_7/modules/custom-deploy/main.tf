resource "aws_instance" "web_server" {
	ami = var.ami_id
	instance_type = var.instance_type
	key_name = var.key_name
	subnet_id = aws_subnet.Ejercicio7_subnet.id
 	vpc_security_group_ids = [aws_security_group.web_sg.id]
	associate_public_ip_address = true
	
  tags = {
		Name = "Ej7_Terraform-Ec2"
	}

  # Configuracion necesario para que los provisioners funcionen

  connection {
    type = "ssh"
    user = "ec2-user"
    private_key = file(var.key_file_path) # Busca el archivo .pem en la carpeta
    host = self.public_ip
  }

  # Provisioner para ejecutar los comandos

  provisioner "remote-exec" {
    inline = [
      "sudo yum update -y",
      "sudo yum install -y httpd git",
      "sudo systemctl start httpd",
      "sudo systemctl enable httpd",
      "sudo git clone https://github.com/mauricioamendola/chaos-monkey-app.git /var/www/html/app",
      "sudo cp -r /var/www/html/app/* /var/www/html/" # Movemos el contenido a la raíz de apache
    ]
  }
}

# Crear VPC

resource "aws_vpc" "Ejercicio7_vpc" {
	cidr_block = var.vpc_cidr
	enable_dns_hostnames = true

	tags = {
		Name = "test-terraform-vpc"
	}
}

# Crear Subnet

resource "aws_subnet" "Ejercicio7_subnet" {
	vpc_id = aws_vpc.Ejercicio7_vpc.id
	cidr_block = var.subnet_cidr
	availability_zone = var.az

	tags = {
		Name = "test-terraform-subnet"
	}
}

# Internal Gateway

resource "aws_internet_gateway" "Ejercicio7_igw" {
	vpc_id = aws_vpc.Ejercicio7_vpc.id

	tags = {
		Name = "test-terraform-ig"
	}
}

# Crear Tabla de Ruta

resource "aws_route_table" "Ejercicio7_ort" {
	vpc_id = aws_vpc.Ejercicio7_vpc.id

	route {
		cidr_block = "0.0.0.0/0"
		gateway_id = aws_internet_gateway.Ejercicio7_igw.id
	}

	tags = {
		Name = "test-terraform-rt"
	}
}

# Route Table Association

resource "aws_route_table_association" "Ejercicio7_ort_assoc" {
	subnet_id = aws_subnet.Ejercicio7_subnet.id
	route_table_id = aws_route_table.Ejercicio7_ort.id
}

# Security Group

resource "aws_security_group" "web_sg" {
	name = "web-server-sg"
	description = "Allow SSH & HTTP"
  vpc_id = aws_vpc.Ejercicio7_vpc.id

  # Regla HTTP (web)

  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Regla SSH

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
