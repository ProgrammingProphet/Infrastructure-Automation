
module "vpc" {
  source = "../../modules/vpc"

#   subnet_id = module.vpc.private_subnet_ids[0]

  project_name = var.project_name
  environment  = var.environment

  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets = ["10.0.11.0/24", "10.0.12.0/24"]

  azs = ["ap-south-1a", "ap-south-1b"]
}


# Security Group for EC2 - production ready
module "security_group" {
  source = "../../modules/security_group"

  vpc_id       = module.vpc.vpc_id
  project_name = var.project_name
  environment  = var.environment
 
  name_suffix = "ec2-sg" # sg for ec2
  source_security_group_ids = [module.alb_sg.sg_id]
  # source_security_group_ids = [module.security_group.sg_id]
  allowed_http_cidr_blocks = ["0.0.0.0/0"]
  allowed_ssh_cidr_blocks = var.allowed_ssh_cidr_blocks 
}


module "ec2" {
  source = "../../modules/ec2"

  project_name = var.project_name
  environment  = var.environment

  subnet_id         = module.vpc.public_subnet_ids[0]
  security_group_id = module.security_group.sg_id

  instance_type = "t3.micro"
  key_name      = "shopshere-key"
#   ami           = "ami-0f5ee92e2d63afc18" # Amazon Linux 2023 AMI
  ami           = "ami-05d2d839d4f73aafb" # Ubuntu 24.04 LTS

}




# module "alb" {
#   source = "../../modules/alb"

#   project_name = var.project_name
#   environment  = var.environment

#   vpc_id     = module.vpc.vpc_id
#   subnet_ids = module.vpc.public_subnet_ids

#   security_group_id  = module.security_group.sg_id
#   target_instance_id = module.ec2.instance_id
# }

# Security Group for ALB - production ready
module "alb_sg" {
  source = "../../modules/security_group"

  vpc_id       = module.vpc.vpc_id
  project_name = var.project_name
  environment  = var.environment
  source_security_group_ids = [module.security_group.sg_id]
  name_suffix = "alb-sg" # sg for alb
  allowed_http_cidr_blocks = ["0.0.0.0/0"]
  allowed_ssh_cidr_blocks  = [] # no SSH for ALB
}

# ALB - production ready
module "alb" {
  source = "../../modules/alb"

  project_name = var.project_name
  environment  = var.environment

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.public_subnet_ids

  security_group_id  = module.alb_sg.sg_id
  target_instance_id = module.ec2.instance_id
}









# module "rds_sg" {
#   source = "../../modules/security_group"

#   vpc_id       = module.vpc.vpc_id
#   project_name = var.project_name
#   environment  = var.environment

#   name_suffix = "rds-sg" # sg for rds

#   allowed_ssh_cidr_blocks = [module.security_group.sg_id]
#   allowed_http_cidr_blocks  = []
# }