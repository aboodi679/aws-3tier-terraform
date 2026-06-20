# AWS 3-Tier Web Architecture

A production-style 3-Tier Web Architecture deployed on Amazon Web Services (AWS).

This project demonstrates how modern applications are separated into independent layers for security,
scalability, and maintainability.

## Architecture Overview

The architecture consists of:

### Presentation Layer

* Application Load Balancer (ALB)
* Receives user traffic from the internet
* Distributes requests to application servers

### Application Layer

* EC2 Instances
* Hosts the web application
* Deployed inside private subnets

### Database Layer

* Amazon RDS (MySQL)
* Stores application data
* Accessible only from application servers

---

## AWS Services Used

* Amazon VPC
* Public Subnets
* Private Subnets
* Internet Gateway
* NAT Gateway
* Route Tables
* EC2
* Application Load Balancer
* Target Groups
* Amazon RDS (MySQL)
* Security Groups

---

## Network Design

### VPC

```text
10.0.0.0/16
```

### Public Subnets

```text
10.0.1.0/24
10.0.2.0/24
```

Used for:

* Load Balancer
* NAT Gateway

### Private Application Subnets

```text
10.0.3.0/24
10.0.4.0/24
```

Used for:

* EC2 Application Servers

### Private Database Subnets

```text
10.0.5.0/24
10.0.6.0/24
```

Used for:

* Amazon RDS

---

## Deployment Steps

### 1. Create VPC

Create a VPC with CIDR block:

```text
10.0.0.0/16
```

---

### 2. Create Subnets

Create:

* 2 Public Subnets
* 2 Private Application Subnets
* 2 Database Subnets

Across multiple Availability Zones for High Availability.

---

### 3. Configure Internet Gateway

Attach an Internet Gateway to the VPC.

Public Route Table:

```text
0.0.0.0/0 → Internet Gateway
```

---

### 4. Configure NAT Gateway

Deploy NAT Gateway inside a Public Subnet.

Private Route Table:

```text
0.0.0.0/0 → NAT Gateway
```

---

### 5. Launch EC2 Instances

Configuration:

```text
AMI: Ubuntu
Instance Type: t2.micro
Subnet: Private Subnet
Public IP: Disabled
```

Install Apache:

```bash
sudo apt update
sudo apt install apache2 -y
```

Create test page:

```bash
echo "Hello from AWS 3-tier architecture" > /var/www/html/index.html
```

---

### 6. Create Application Load Balancer

Configure:

* Internet-facing
* Public Subnets
* Target Group with EC2 Instances

Traffic Flow:

```text
User → Load Balancer → EC2
```

---

### 7. Create Amazon RDS

Database Engine:

```text
MySQL
```

Configuration:

* Private Subnets
* Public Access Disabled

Security Group:

```text
Allow TCP 3306 from EC2 Security Group
```

---

### 8. Validate Deployment

Access the Load Balancer DNS name:

```text
http://<load-balancer-dns>
```

Expected Output:

```text
Hello from AWS 3-tier architecture
```

---

## Security Best Practices

* EC2 instances deployed in private subnets
* Database not publicly accessible
* Security Groups restrict traffic
* Load Balancer exposed to the internet
* NAT Gateway used for outbound internet access

---

## Future Improvements

* Auto Scaling Group (ASG)
* CloudWatch Monitoring
* CloudWatch Alarms
* Terraform Infrastructure as Code
* CI/CD Pipeline using GitHub Actions
* AWS WAF
* SSL/TLS using AWS Certificate Manager

---

## Learning Outcomes

Through this project, I learned:

* AWS Networking Fundamentals
* VPC Design
* Subnet Planning
* Route Tables
* Security Groups
* Load Balancing
* High Availability Concepts
* Database Isolation
* Cloud Architecture Best Practices

---

## Author

Muhammad Abdullah 

Software Engineering Student

Learning AWS Cloud Engineering and Solutions Architecture.
