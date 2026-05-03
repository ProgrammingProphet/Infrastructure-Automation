output "ec2_public_ip" {
  value = module.ec2.public_ip
}

output "ec2_instance_id" {
  value = module.ec2.instance_id
}

output "ec2_key_name" {
  value = module.ec2.key_name
}

# create ssh connection string  
output "ssh_connection" {
  value = "ssh -i ${module.ec2.key_name}.pem ubuntu@${module.ec2.public_ip}"
}

output "alb_url" {
  value = module.alb.alb_dns_name
}