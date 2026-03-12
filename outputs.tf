output "load_balancer_dns" {
  description = "Paste this into your browser to test"
  value       = module.alb.alb_dns_name
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "rds_endpoint" {
  value     = module.rds.rds_endpoint
  sensitive = true
}

output "ec2_instance_ids" {
  value = module.ec2.instance_ids
}
