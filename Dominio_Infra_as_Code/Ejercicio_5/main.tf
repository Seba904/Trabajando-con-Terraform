resource "aws_instance" "web_server" {
	ami = var.ami_id
	instance_type = var.instance_type
	key_name = var.key_name
	subnet_id = aws_subnet.Ejercicio5_subnet.id
 	vpc_security_group_ids = [aws_security_group.web_sg.id]
	associate_public_ip_address = true
	
  tags = {
		Name = "Ej5_Terraform-Ec2"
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
