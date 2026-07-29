# 🚀 Terraform + Ansible AWS Infrastructure Automation

This project demonstrates Infrastructure as Code (IaC) using **Terraform** and **Ansible** on **AWS EC2**.

## 📌 Project Overview

This project automates:

- Provisioning AWS EC2 instances using Terraform
- Creating Security Groups
- Creating AWS Key Pair
- Configuring Ansible Inventory
- Installing Nginx using Ansible
- Installing Docker using Ansible
- Managing multiple servers from an Ansible Control Node

---

## 🛠️ Technologies Used

- Terraform
- Ansible
- AWS EC2
- Ubuntu 22.04
- Git & GitHub
- Linux
- SSH

---

## 📁 Project Structure

```
terraform-ansible-project/
│
├── terraform/
│   ├── ec2.tf
│   ├── provider.tf
│   ├── terraform.tf
│   ├── output.tf
│   └── s3.tf
│
├── inventory/
│   └── hosts
│
├── playbooks/
│   ├── install-nginx.yml
│   └── install_docker.yml
│
├── screenshots/
│
├── .gitignore
└── README.md
```

---

## ⚙️ Infrastructure Created

Terraform provisions:

- 1 Ansible Master Server
- 3 Managed Nodes
- AWS Key Pair
- Security Group
- Default VPC

---

## 🔧 Ansible Configuration

Inventory contains:

- server1
- server2
- server3

---

## 📦 Playbooks

### Install Nginx

```bash
ansible-playbook playbooks/install-nginx.yml
```

### Install Docker

```bash
ansible-playbook playbooks/install_docker.yml
```

---

## ✅ Verify

Ping all servers

```bash
ansible ansible_servers -m ping
```

Check Docker

```bash
ansible server1 -a "docker ps"
```

Check Nginx

```bash
ansible server1 -a "systemctl status nginx"
```

---

## 🚀 Terraform Commands

Initialize

```bash
terraform init
```

Validate

```bash
terraform validate
```

Plan

```bash
terraform plan
```

Apply

```bash
terraform apply
```

Destroy

```bash
terraform destroy
```

---

## 📚 Learning Outcomes

- Infrastructure as Code (IaC)
- AWS EC2 Provisioning
- Terraform Modules
- SSH Key Management
- Ansible Inventory
- Configuration Management
- Nginx Automation
- Docker Automation
- Git & GitHub Version Control

---

## 👨‍💻 Author

**Ishwar Gosavi**

GitHub: https://github.com/ishwar329

LinkedIn: *(Add your LinkedIn profile here)*

---

## ⭐ Future Improvements

- Jenkins CI/CD Integration
- Docker Compose
- Kubernetes Deployment
- AWS Load Balancer
- Route53
- Terraform Modules
- Ansible Roles
- Dynamic Inventory
- GitHub Actions
