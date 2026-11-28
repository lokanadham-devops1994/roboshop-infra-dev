data "aws_ami" "jointdevops" {
    most_recent = true
    owners      = ["973714476881"] # Canonical's official AWS Account ID
     
    filter {
    name   = "name" 
    values = ["Redhat-9-DevOps-Practice"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

}

output "ami_id" {
  value = data.aws_ami.jointdevops.id
}

data "aws_ssm_parameter" "public_subnet_ids" {
  name = "/${var.project}/${var.environment}/public_subnet_ids"
}

data "aws_ssm_parameter" "bastion_sg_id" {
  name = "/${var.project}/${var.environment}/bastion_sg_id"
}