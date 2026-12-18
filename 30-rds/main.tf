
module "db" {
  source = "terraform-aws-modules/rds/aws"

  identifier = "${var.project}-${var.environment}"

  # Database engine
  engine            = "mysql"
  engine_version    = "8.4.13"
  instance_class    = "db.t3.micro"
  allocated_storage = 20

  db_name  = "cities"
  username = "root"
  port     = 3306

  # AWS manages the master password
  manage_master_user_password = true

  # Security group
  vpc_security_group_ids = [local.mysql_sg_id]

  # Database subnet group
  create_db_subnet_group = false
  db_subnet_group_name   = local.database_subnet_group_name

  # Parameter group
  family               = "mysql8.4"
  major_engine_version = "8.4"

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

  # Automated backups disabled for temporary lab
  backup_retention_period = 0

  # Database deletion settings
  deletion_protection = false
  skip_final_snapshot = true

  # Resource tags
  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-mysql"
    }
  )
}

