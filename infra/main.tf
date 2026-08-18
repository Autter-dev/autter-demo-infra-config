resource "aws_security_group" "db" {
  name = "autter-demo-db"
  ingress { from_port = 5432 to_port = 5432 protocol = "tcp" cidr_blocks = ["0.0.0.0/0"] }
}
