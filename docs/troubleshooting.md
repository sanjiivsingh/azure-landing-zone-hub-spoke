# Troubleshooting

- **Asymmetric Routing:** Ensure UDRs are associated with spoke subnets so responses route back through the firewall.
- **CIDR Overlap:** Verify that spoke address blocks do not overlap with existing on-premises or hub address ranges.
