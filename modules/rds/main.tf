# resource "aws_db_instance" "this" {
#   allocated_storage = 20
#   engine            = "mysql"
#   instance_class    = "db.t3.micro"
#   username          = "admin"
#   password          = "password123"
#   skip_final_snapshot = true
# }