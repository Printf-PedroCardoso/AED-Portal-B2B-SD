# ==============================================================================
# Módulo de Computação - Mensageria Redpanda rp-2 Dedicado - Requisito INF-05
# ==============================================================================

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "msg" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = var.security_group_ids
  iam_instance_profile   = var.iam_instance_profile

  # Volume raiz EBS gp3 50 GB criptografado (INF-05, RES-11)
  root_block_device {
    volume_type           = "gp3"
    volume_size           = 50
    encrypted             = true
    delete_on_termination = true
    tags = merge(
      var.tags,
      {
        Name = "${var.project_name}-${var.environment}-msg-root"
      }
    )
  }

  user_data = fileexists(var.user_data_script_path) ? file(var.user_data_script_path) : null

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-${var.environment}-msg-rp2"
      Role = "Messaging"
      Node = "rp-2"
    }
  )

  lifecycle {
    ignore_changes = [ami]
  }
}
