provider "aws" {
  region = var.region
}

resource "aws_ebs_volume" "ebs_volumes" {
  for_each          = var.volumes
  availability_zone = var.availability_zone
  size              = each.value.size
  type              = each.value.type

  tags = {
    Name = each.key
  }
}
