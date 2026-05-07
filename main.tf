module "vpc" {
  source = "./modules/vpc"

  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
}

module "security_group" {
  source = "./modules/security-group"

  vpc_id = module.vpc.vpc_id
}

module "ec2" {
  source = "./modules/ec2"

  ami_id        = "ami-07a00cf47dbbc844c"
  instance_type = var.instance_type
  subnet_id     = module.vpc.subnet_id
  sg_id         = module.security_group.sg_id
}