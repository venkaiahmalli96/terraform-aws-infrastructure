variable "aws_region" {
  description = "AWS region"
  default     = "eu-west-1"
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI for eu-west-1"
  default     = "ami-0c609697444819bfe"
}

variable "instance_type" {
  description = "EC2 instance type"
  default     = "t3.micro"
}
