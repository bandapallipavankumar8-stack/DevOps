# 1. Fetch the latest Amazon Linux 2023 AMI in Mumbai (uses yum/dnf)
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["137112412989"] # AWS official owner ID

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"] # Targets Amazon Linux 2023
  }
}

# 2. Create the EC2 Instance using YUM
resource "aws_instance" "web_server" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro" # Free-tier eligible
  
  subnet_id              = "subnet-mumbaiA123" # Replace with your real Mumbai Subnet ID
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  # Script using YUM to install and start Nginx on boot
  user_data = <<-EOF
              #!/bin/bash
              sudo yum update -y
              sudo yum install nginx -y
              sudo systemctl enable nginx
              sudo systemctl start nginx
              EOF

  tags = {
    Name = "mumbai-yum-web-server"
  }
}
