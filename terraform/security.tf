resource "aws_security_group" "public_sg" {
  name        = "${var.project_name}-public-sg"
  description = "Security Group for public resource"
  vpc_id      = aws_vpc.main.id
  ingress {
    description = "HTPPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }
  egress {
    from_port = 0
    to_port   = 0
    protocol  = "-1"
    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }
  tags = {
    Name        = "${var.project_name}-public-sg"
    Environment = var.environment
    Managedby   = "Terraform"
  }
}
resource "aws_security_group" "private_sg" {
  name        = "${var.project_name}-private_sg"
  description = "Security Group for private workloads"
  vpc_id      = aws_vpc.main.id
  ingress {
    description = "Allow HTTPS from Public Security Group"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    security_groups = [
      aws_security_group.public_sg.id
    ]
  }
  egress {
    from_port = 0
    to_port   = 0
    protocol  = "-1"
    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }
  tags = {
    Name        = "${var.project_name}-private_sg"
    Environment = var.environment
    Managedby   = "Terraform"
  }
}