provider "aws" {
  region = var.aws_region
}

# ---------------- VPC MODULE ---------------- #

module "vpc" {
  source = "../modules/vpc"

  vpc_name           = var.vpc_name
  vpc_cidr           = var.vpc_cidr
  public_subnets     = var.vpc_public_subnets
  private_subnets    = var.private_subnets
  azs                = var.azs
  enable_nat_gateway = var.enable_nat_gateway
  create_eip         = var.create_eip
  create_ec2_sg      = var.create_ec2_sg
  ec2_ingress_rules  = var.ec2_ingress_rules
}

# ---------------- ECS CLUSTER ---------------- #

resource "aws_ecs_cluster" "this" {
  name = "${var.project_name}-${var.environment}-cluster"
}

# ---------------- IAM ROLE ---------------- #

resource "aws_iam_role" "ecs_task_execution_role" {
  name = "${var.project_name}-${var.environment}-execution-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "ecs_task_execution_role_policy" {
  role       = aws_iam_role.ecs_task_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

# ---------------- TASK DEFINITION ---------------- #

resource "aws_ecs_task_definition" "this" {
  family                   = "${var.project_name}-${var.environment}-task"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = var.cpu
  memory                   = var.memory

  execution_role_arn = aws_iam_role.ecs_task_execution_role.arn

  container_definitions = jsonencode([
    {
      name  = var.container_name
      image = var.container_image

      portMappings = [
        {
          containerPort = var.container_port
          hostPort      = var.container_port
          protocol      = "tcp"
        }
      ]

      environment = [
        {
          name  = "HTTP_PORT"
          value = tostring(var.container_port)
        }
      ]
    }
  ])
}

# ---------------- ECS SERVICE ---------------- #

resource "aws_ecs_service" "this" {
  name            = "${var.project_name}-${var.environment}-service"
  cluster         = aws_ecs_cluster.this.id
  task_definition = aws_ecs_task_definition.this.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    subnets = module.vpc.public_subnet_ids

    security_groups = [
      module.vpc.ec2_sg_id
    ]

    assign_public_ip = true
  }
}