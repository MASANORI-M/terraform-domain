# EC2インスタンス
resource "aws_instance" "main" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  key_name               = var.key_name

  user_data = base64encode(templatefile("${path.module}/user_data.sh", {
    project_name = var.tags.Name
  }))

  root_block_device {
    volume_size = var.root_volume_size
    volume_type = "gp3"
    encrypted   = true

    tags = merge(var.tags, {
      Name = "${var.tags.Name}-root-volume"
    })
  }

  tags = merge(var.tags, {
    Name = "${var.tags.Name}-ec2"
  })
}

# ターゲットグループアタッチメント
resource "aws_lb_target_group_attachment" "main" {
  target_group_arn = var.target_group_arn
  target_id        = aws_instance.main.id
  port             = 80
}
