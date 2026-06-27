#!/bin/bash
# ============================================
# Step 3: Create Public IP for Load Balancer
# ============================================
# Standard SKU is required for:
# - Zone redundancy
# - SLA guarantees (99.99%)
# - HTTPS health probes
# Static allocation ensures IP doesn't change on restart.

az network public-ip create \
  --resource-group ha-lb-rg \
  --name lb-public-ip \
  --sku Standard \
  --allocation-method Static

echo "✅ Public IP created successfully"
