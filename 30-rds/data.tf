data "aws_ssm_parameter" "database_subnet_group_name" {
  name = "/${var.project}/${var.environment}/database_subnet_group_name"
}

data "aws_ssm_parameter" "mysql_sg_id" {
  name = "/roboshop/dev/mysql_sg_id"
}