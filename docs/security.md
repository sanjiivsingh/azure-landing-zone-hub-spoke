# Security & Zero-Trust Network Controls

## Controls Implemented
- **Egress Filtering:** Default routes force all Internet-bound traffic through Azure Firewall for stateful L3-L7 inspection.
- **Micro-Segmentation:** Network Security Groups on each subnet restrict inter-tier communication.
- **Private PaaS:** Workload databases and storage consume Private Endpoints, eliminating public IP addresses.
