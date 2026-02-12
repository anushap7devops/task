module "networking" {
  source              = "./modules/networking"
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
}

module "ec2" {
  source            = "./modules/ec2"
  subnet_id         = module.networking.public_subnet_id
  vpc_id            = module.networking.vpc_id
  instance_type     = var.instance_type
  key_name          = var.key_name
  github_repo       = var.github_repo
}

module "snapshot" {
  source    = "./modules/ebs-snapshot"
  volume_id = module.ec2.jenkins_volume_id
}
