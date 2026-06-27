#!/bin/bash
# ============================================
# Step 6: Create Load Balancing Rule
# ============================================
# Rule defines how traffic is distributed:
# - Protocol: TCP
# - Frontend port 80 → Backend port 80
# - Links frontend IP, backend pool and health probe together

az network lb rule create \
  --resource-group ha-lb-rg \
  --lb-name ha-load-balancer \
  --name http-rule \
  --protocol Tcp \
  --frontend-port 80 \
  --backend-port 80 \
  --frontend-ip-name frontend-config \
  --backend-pool-name backend-pool \
  --probe-name http-health-probe

echo "✅ Load Balancing Rule created successfully"
