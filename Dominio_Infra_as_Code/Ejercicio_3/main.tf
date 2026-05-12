resource "aws_instance" "Ejercicio_3" {
	ami = "ami-098e39bafa7e7303d"
	instance_type = "t3.micro"
	key_name = "vockey"
	subnet_id = aws_subnet.Ejercicio3_subnet.id
 	vpc_security_group_ids = [aws_security_group.Ejercicio3_sg.id]
	associate_public_ip_address = true
	tags = {
		Name = "Ej3_Terraform-Ec2"
	}
}
