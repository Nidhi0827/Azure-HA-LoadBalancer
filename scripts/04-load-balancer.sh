#!/bin/bash
# ============================================
# Step 4: Create Azure Load Balancer
# ============================================
# Creates the LB with:
# - Frontend IP config (entry point for traffic)
# - Backend pool (group of VMs that receive traffic)

az network lb create \
  --resource-group ha-lb-rg \
  --name ha-load-balancer \
  --sku Standard \
  --public-ip-address lb-public-ip \
  --frontend-ip-name frontend-config \
  --backend-pool-name backend-pool

echo "✅ Load Balancer created successfully"
