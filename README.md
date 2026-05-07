# Terraform AWS Production Infrastructure

A robust, production-grade Infrastructure as Code (IaC) project built utilizing Terraform and Amazon Web Services (AWS).

This repository demonstrates the provisioning and management of scalable AWS infrastructure using a modular Terraform architecture, adhering to real-world DevOps and cloud engineering best practices.

---

## 📌 Project Overview

This infrastructure automatically deploys the following core components:

*   **Custom Virtual Private Cloud (VPC)**
*   **Public Subnet** for external-facing resources
*   **Internet Gateway** to enable internet connectivity
*   **Route Table** for traffic routing
*   **Security Group** configured for web and administrative access
*   **EC2 Instance** as the compute layer
*   **Nginx Web Server** provisioned automatically

The project utilizes a structured, module-based approach to ensure reusability, maintainability, and scalability.

![Module Based Approach](screenshot/module%20based%20approach.png)

---

## 🏗️ Infrastructure Architecture

```mermaid
graph TD
    TF[Terraform] -->|Applies Config| AWS_Cloud
    
    subgraph AWS_Cloud[AWS Cloud]
        VPC[Custom VPC]
        IGW[Internet Gateway]
        
        VPC --- IGW
        
        subgraph Public_Subnet[Public Subnet]
            RT[Route Table]
            SG[Security Group <br/> Ports 80 & 22]
            EC2[EC2 Instance]
            Nginx[Nginx Web Server]
            
            RT -.->|Routes Internet Traffic| IGW
            SG -->|Firewall Rules| EC2
            EC2 -->|Bootstraps| Nginx
        end
        VPC --- Public_Subnet
    end
```

![VPC Resource Map](screenshot/vpc%20resource%20map.png)

---

## 🧠 Technologies & Tools

*   **Infrastructure as Code:** Terraform
*   **Cloud Provider:** AWS (Amazon Web Services)
*   **Compute:** EC2 (Elastic Compute Cloud)
*   **Networking:** Amazon VPC
*   **Security:** AWS Security Groups
*   **OS & Server:** Linux, Nginx

---

## 📂 Repository Structure

The architecture is split into reusable modules.

```text
terraform-aws-prod-infra/
│
├── main.tf                 # Entry point for module execution
├── provider.tf             # AWS provider configuration
├── variables.tf            # Global variables declaration
├── terraform.tfvars        # Values for defined variables
├── outputs.tf              # Outputs the final public IP
│
└── modules/
    ├── vpc/                # Networking foundations
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    ├── security-group/     # Firewall rule configurations
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    └── ec2/                # Compute instance provisioning
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

### Module Design & Configuration
![Variables](screenshot/variab;es.png)
![TFVars](screenshot/tfvars.png)

---

## 🚀 Key Features

*   **Infrastructure as Code (IaC):** Entire setup is version-controlled and reproducible.
*   **Modular Architecture:** Clean separation of concerns (Networking, Security, Compute).
*   **Automated Bootstrapping:** Nginx is installed and started automatically via EC2 `user_data`.
*   **Production-Ready Networking:** Custom VPC setup instead of relying on default resources.

---

## 🔥 Module Highlights

### 1. VPC Module
Establishes the isolated network environment.
*   **Resources Created:** VPC, Public Subnet, Internet Gateway, Route Table, Route Table Association.
![VPC Created](screenshot/vpc%20creted.png)

### 2. Security Group Module
Defines the firewall rules for the instance.
*   **Rules:** Allows inbound HTTP (Port 80) for web traffic and SSH (Port 22) for administration.
![Security Group](screenshot/sg.png)

### 3. EC2 Module
Deploys the actual compute resource.
*   **Resources Created:** EC2 Instance configured with an automated startup script for Nginx.
![EC2 Instance](screenshot/ec2.png)

---

## ⚡ Deployment Instructions

### Prerequisites

*   [Terraform](https://developer.hashicorp.com/terraform/downloads) installed locally.
*   [AWS CLI](https://aws.amazon.com/cli/) configured with an active AWS account.

Configure your AWS credentials:
```bash
aws configure
```
*Provide your AWS Access Key, Secret Key, and preferred default region.*

### Execution Steps

**1. Clone Repository**
```bash
git clone https://github.com/hridyen/terraform-IAC-modulee-based-project.git
cd terraform-IAC-modulee-based-project
```

**2. Initialize Terraform**
Prepares the working directory and downloads necessary provider plugins.
```bash
terraform init
```
![Terraform Initiated](screenshot/terraform%20succesfulyy%20initiated.png)

**3. Validate Configuration**
Checks the configuration files for syntax errors.
```bash
terraform validate
```

**4. Preview Infrastructure Changes**
Generates an execution plan outlining what resources will be created.
```bash
terraform plan
```

**5. Deploy Infrastructure**
Applies the configuration to provision resources in AWS.
```bash
terraform apply -auto-approve
```

---

## 🌐 Validating the Deployment

Once the deployment finishes, Terraform will output the public IP address of the EC2 instance:
```bash
terraform output
```

Navigate to the provided IP address in your web browser:
```text
http://<YOUR_PUBLIC_IP>
```

You should see the default Nginx welcome page confirming successful deployment.
![Nginx Success](screenshot/successfully%20installed%20ngix.png)

---

## 🧹 Cleanup

To avoid incurring unexpected AWS charges, destroy the infrastructure when you are finished testing:
```bash
terraform destroy -auto-approve
```

---

## 📈 Future Enhancements

*   **Private Subnets & NAT Gateway:** Enhanced security for backend resources.
*   **Application Load Balancer & Auto Scaling Group:** High availability and dynamic scaling.
*   **Remote State Management:** Utilizing S3 and DynamoDB for team collaboration.
*   **CI/CD Pipeline Integration:** Automated validation and deployment workflows.

---

## 👨‍💻 Author

Built by **Hriday** as part of a continuous DevOps and Cloud Engineering learning journey.

---

## 📜 License

This project is open-source and available for educational and reference purposes.
