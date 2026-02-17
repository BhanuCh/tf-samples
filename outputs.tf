output "ebs_volume_ids" {
  description = "IDs of created EBS volumes"
  value       = { for k, v in aws_ebs_volume.ebs_volumes : k => v.id }
}

output "ebs_volume_arns" {
  description = "ARNs of created EBS volumes"
  value       = { for k, v in aws_ebs_volume.ebs_volumes : k => v.arn }
}
