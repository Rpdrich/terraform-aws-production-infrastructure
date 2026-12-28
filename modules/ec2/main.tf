resource "aws_instance" "web" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.security_group_id]
  associate_public_ip_address = true

  user_data = <<-USERDATA
    #!/bin/bash
    dnf install -y nginx

    cat <<'HTML' > /usr/share/nginx/html/index.html
    <!DOCTYPE html>
    <html>
      <head>
        <title>Terraform AWS Infrastructure</title>
      </head>
      <body>
        <h1>Successfully Deployed!</h1>
        <p>Web server deployed using Terraform.</p>
        <p>Environment: ${var.environment}</p>
      </body>
    </html>
    HTML

    systemctl enable nginx
    systemctl start nginx
  USERDATA

  root_block_device {
    volume_size = var.root_volume_size
    volume_type = "gp3"
    encrypted   = true
  }

  metadata_options {
    http_tokens = "required"
  }

  tags = {
    Name        = "${var.project_name}-${var.environment}-Web-Server"
    Environment = var.environment
  }
}
