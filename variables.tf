variable "region" {
  description = "AWS region"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for EBS volumes"
  type        = string
}

variable "volumes" {
  description = "Map of EBS volumes to create"
  type = map(object({
    size = number
    type = string
  }))
}
