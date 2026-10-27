# Architecture Specification: Azure Hub-and-Spoke Network Landing Zone

## Overview
This architecture establishes an enterprise **Hub-and-Spoke topology** aligned with the **Microsoft Cloud Adoption Framework (CAF)**.

## Architectural Components
1. **Central Hub VNet (`10.0.0.0/16`):** Houses central egress inspection (Azure Firewall), administrative access (Azure Bastion), and hybrid cross-premises gateway connectivity.
2. **Workload Spoke VNet (`10.1.0.0/16`):** Hosts application compute, databases, and PaaS private endpoints with micro-segmentation.
3. **Forced Egress Tunneling (UDR):** Route tables associated with spoke subnets forward all outbound `0.0.0.0/0` traffic directly to the Azure Firewall private IP.
4. **Bidirectional VNet Peering:** Low-latency, high-bandwidth interconnect between Hub and Spoke with transit routing support.
