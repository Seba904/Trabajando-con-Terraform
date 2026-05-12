module "vpc" {
    source = "./modules/networking"
    vpc_cidr = "10.0.0.0/16"
}

module "db" {
    source = "./modules/database"
    subnet_ids = module.vpc.public_subnets
    vpc_id = module.vpc.vpc_id
}

module "web_servers" {
    source = "./modules/compute"
    subnet_ids = module.vpc.public_subnets
    vpc_id = module.vpc.vpc_id
    db_address = module.db.db_endpoint
}