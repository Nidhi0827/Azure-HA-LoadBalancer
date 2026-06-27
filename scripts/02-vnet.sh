#!/bin/bash
# ============================================
# Step 2: Create Virtual Network and Subnet
# ============================================
# VNet is the private network your VMs live in.
# /16 gives 65,536 IPs for the VNet.
# /24 subnet gives 254 usable IPs for VMs.

az network vnet create \
  --resource-group ha-lb-rg \
  --name ha-vnet \
  --address-prefix 10.0.0.0/16 \
  --subnet-name backend-subnet \
  --subnet-prefix 10.0.1.0/24

echo "✅ Virtual Network and Subnet created successfully"
