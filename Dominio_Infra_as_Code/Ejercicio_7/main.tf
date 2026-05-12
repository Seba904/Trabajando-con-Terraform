variable "region" {
	default = "us-east-1"
}

module "deploy-instance" {
    source = "./modules/custom-deploy"
    count = 1
    vpc_cidr = "172.16.0.0/16"
    subnet_cidr = "172.16.1.0/24"
    az = "us-east-1a"
    instance_name = "ec2-instance-web01"
    instance_type = "t3.micro"
    ami_id = "ami-098e39bafa7e7303d"
    key_name = "vockey"
    key_file_path = "./labsuser.pem"  
}

output "ec2-instance-id" {
    value = module.deploy-instance.0.ec2-instance-id
}

output "ec2-instance-dns" {
    value = module.deploy-instance.0.ec2-instance-dns
}