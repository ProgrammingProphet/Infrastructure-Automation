resource "aws_instance" "this" {
  ami                    = var.ami
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  key_name               = var.key_name

  associate_public_ip_address = true
  # associate_public_ip_address = false # production ready
  user_data = file("${path.module}/user-data.sh")

  # user_data = templatefile("${path.module}/user-data.sh", {     # for passing variables - dynamic values
  #   project     = var.project_name
  #   environment = var.environment
  # })

  #   echo "<h1>${project} - ${environment}</h1>" > /var/www/html/index.html
  tags = {
    Name = "${var.project_name}-${var.environment}-ec2"
  }
}

