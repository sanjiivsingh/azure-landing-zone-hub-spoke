# Azure Hub-and-Spoke Landing Zone (Terraform)

[![Terraform Validate](https://github.com/sanjiivsingh/azure-landing-zone-hub-spoke/actions/workflows/terraform-validate.yml/badge.svg)](https://github.com/sanjiivsingh/azure-landing-zone-hub-spoke/actions)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

An enterprise-grade, modular Terraform landing zone implementing a **Hub-and-Spoke network topology** with **Azure Firewall**, **Azure Bastion**, **micro-segmented workload subnets**, and **User-Defined Routes (UDR)** adhering to the **Microsoft Cloud Adoption Framework (CAF)**.

---

## 🏛️ Architecture Overview

```mermaid
flowchart TD
    subgraph HubVNet["🌐 Central Hub Network (10.0.0.0/16)"]
        AFW[Azure Firewall
Standard / Premium Policy]
        BASTION[Azure Bastion Subnet]
        GW[GatewaySubnet
VPN / ExpressRoute Ready]
        MGMT[Management Subnet]
    end

    subgraph SpokeVNet["💼 Workload Spoke Network (10.1.0.0/16)"]
        APP[App Subnet 10.1.1.0/24
NSG Filtered]
        DATA[Data Subnet 10.1.2.0/24
Private DB Access]
        PE[Private Endpoints 10.1.3.0/24]
        UDR[User-Defined Route Table
0.0.0.0/0 -> Azure Firewall]
    end

    HubVNet <-->|Bidirectional VNet Peering| SpokeVNet
    APP --> UDR
    DATA --> UDR
    UDR -->|Forced Inspection| AFW
```

---

## 🌟 Key Features
- **Central Transit Hub:** Virtual network hosting Azure Firewall and reserved subnets for Bastion and Gateway connectivity.
- **Zero-Trust Egress Routing:** Custom User-Defined Route tables (UDR) forcing all outbound Internet traffic (`0.0.0.0/0`) through Azure Firewall for stateful L3-L7 packet filtering.
- **Micro-Segmented Spoke Subnets:** Dedicated subnets for application workloads, data tier, and private endpoints with Network Security Groups (NSGs).
- **Automated VNet Peering:** Automated bidirectional peering between Hub and Spoke with transit routing flags.
- **Enterprise DevSecOps:** Integrated automated GitHub Actions and Azure DevOps CI/CD validation workflows.

---

## 📁 Repository Structure
```text
azure-landing-zone-hub-spoke/
├── README.md
├── LICENSE
├── CONTRIBUTING.md
├── SECURITY.md
├── CHANGELOG.md
├── docs/                      # Architectural & operational documentation
├── diagrams/                  # Mermaid diagram source definitions
├── modules/
│   ├── hub_network/           # Central Hub VNet, Azure Firewall, Bastion
│   ├── spoke_network/         # Workload Spoke VNet, subnets, UDRs
│   └── peering/               # Bidirectional VNet peering
└── environments/
    └── dev/                   # Dev environment deployment configuration
```

---

## 🚀 Quick Start Deployment

### Prerequisites
- Terraform `>= 1.9.0`
- Azure CLI with `Network Contributor` role.

### Deploying the Dev Environment
```bash
cd environments/dev

# Copy example configurations
cp terraform.tfvars.example terraform.tfvars

# Initialize Terraform
terraform init

# Validate configuration
terraform validate

# Review plan
terraform plan

# Deploy network landing zone
terraform apply
```

---

## 🛡️ DevSecOps & Security
- **Static Linting & Syntax Checks:** Automatic execution of `terraform fmt` and `terraform validate`.
- **Checkov SAST:** Continuous security scanning against CIS Azure benchmarks.
- **Azure DevOps Pipeline:** Pre-configured YAML pipeline template under `pipelines/azure-devops/validation.yml`.

---

## 📄 License
This project is open-source under the [MIT License](LICENSE).
