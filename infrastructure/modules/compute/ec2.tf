resource "aws_instance" "backend_ec2" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.ec2_instance_type
  subnet_id                   = var.public_subnet_id
  key_name                    = var.ec2_key_name
  vpc_security_group_ids      = [aws_security_group.ec2_sg.id]
  associate_public_ip_address = true
  iam_instance_profile        = aws_iam_instance_profile.cloudwatch_profile.name

  tags = {
    Name = var.ec2_name
  }

  user_data = <<-EOF
#!/bin/bash
set -e
apt update -y
apt install -y wget unzip jq apt-transport-https ca-certificates curl software-properties-common

# Install AWS CLI
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
./aws/install

# Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sh get-docker.sh
usermod -aG docker ubuntu
systemctl enable docker
systemctl start docker

# Install NGINX
apt install -y nginx
systemctl enable nginx
systemctl start nginx

rm -f /etc/nginx/sites-enabled/default

cat <<NGINXCONF > /etc/nginx/sites-available/energy-wallet
server {
    listen 80;
    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host \$host;
        proxy_cache_bypass \$http_upgrade;
    }
}
NGINXCONF

ln -s /etc/nginx/sites-available/energy-wallet /etc/nginx/sites-enabled/
systemctl restart nginx

# CloudWatch Agent setup
wget https://s3.amazonaws.com/amazoncloudwatch-agent/ubuntu/amd64/latest/amazon-cloudwatch-agent.deb
dpkg -i amazon-cloudwatch-agent.deb
systemctl enable amazon-cloudwatch-agent
systemctl start amazon-cloudwatch-agent
EOF
} # <-- THIS CLOSING BRACE was missing