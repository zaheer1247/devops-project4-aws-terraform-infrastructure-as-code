output "vpc_name" {
  value       = aws_vpc.main.tags["Name"]
  description = "Name of the VPC"
}

output "internet_gateway_name" {
  value       = aws_internet_gateway.igw.tags["Name"]
  description = "Name of the Internet Gateway"
}

output "subnet_public1_name" {
  value       = aws_subnet.public1.tags["Name"]
  description = "Name of the public subnet 1"
}

output "subnet_public2_name" {
  value       = aws_subnet.public2.tags["Name"]
  description = "Name of the public subnet 2"
}

output "alb_name" {
  value       = aws_lb.this.tags["Name"]
  description = "Name of the Application Load Balancer"
}

output "alb_dns_name" {
  value       = aws_lb.this.dns_name
  description = "DNS name of the Application Load Balancer"
}

output "alb_target_group_name" {
  value       = aws_lb_target_group.tg.tags["Name"]
  description = "Name of the ALB target group"
}

output "ec2_instance_name" {
  value       = aws_instance.web.tags["Name"]
  description = "Name tag of the EC2 instance"
}

output "ec2_instance_public_ip" {
  value       = aws_instance.web.public_ip
  description = "Public IP of the EC2 instance"
}

output "ec2_instance_public_dns" {
  value       = aws_instance.web.public_dns
  description = "Public DNS of the EC2 instance"
}