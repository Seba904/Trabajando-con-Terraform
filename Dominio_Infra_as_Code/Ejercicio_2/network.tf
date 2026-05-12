resource "aws_security_group" "Ejercicio_2_sg" {
	name = "Ejercicio_2_sg"
	description = "Allow SSH"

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
