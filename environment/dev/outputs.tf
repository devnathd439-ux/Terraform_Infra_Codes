output "load_balancer_public_ip" {
  description = "Public IP address of the Azure Load Balancer for accessing the app"
  value       = module.load_balancer.lb_public_ip
}
