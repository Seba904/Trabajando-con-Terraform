resource "aws_instance" "Ejercicio_4" {
	ami = var.ami_id
	instance_type = var.instance_type
	key_name = var.key_name
	subnet_id = aws_subnet.Ejercicio4_subnet.id
 	vpc_security_group_ids = [aws_security_group.Ejercicio4_sg.id]
	associate_public_ip_address = true
	tags = {
		Name = "Ej4_Terraform-Ec2"
	}
}
