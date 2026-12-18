
module "db" {
  source = "terraform-aws-modules/rds/aws"

  identifier = "${var.project}-${var.environment}"

  engine            = "mysql"
  engine_version    = "8.4.13"
  instance_class    = "db.t3.micro"
  allocated_storage = 20

  db_name  = "cities"
  username = "root"
  port     = 3306

  manage_master_user_password = true

  vpc_security_group_ids = [local.mysql_sg_id]

  create_db_subnet_group = false
  db_subnet_group_name   = local.database_subnet_group_name

  family              = "mysql8.4"
  major_engine_version = "8.4"

  deletion_protection = false
  skip_final_snapshot = true

  parameters = [
    {
      name  = "character_set_client"
      value = "utf8mb4"
    },
    {
      name  = "character_set_server"
      value = "utf8mb4"
    }
  ]

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-mysql"
    }
  )
}
