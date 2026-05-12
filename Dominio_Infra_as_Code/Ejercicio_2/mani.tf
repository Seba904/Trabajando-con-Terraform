resource "aws_instance" "Ejercicio_2" {
	ami = "ami-098e39bafa7e7303d"
	instance_type = "t3.micro"
	key_name = "vockey"
  vpc_security_group_ids = [aws_security_group.Ejercicio_2_sg.id]
	tags = {
		Name = "Ej2_Terraform-Ec2"
	}
}
