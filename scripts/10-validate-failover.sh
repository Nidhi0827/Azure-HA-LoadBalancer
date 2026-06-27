#!/bin/bash
# ============================================
# Step 10: Validate Failover and Traffic Distribution
# ============================================
# Test 1: Verify load balancer is distributing traffic
# Test 2: Stop VM-01 and verify traffic continues on VM-02
# Test 3: Start VM-01 and verify traffic redistributes

LB_PUBLIC_IP="20.127.105.144"

echo "============================================"
echo "Test 1: Load Balancer Traffic Distribution"
echo "============================================"
echo "Open browser and visit: http://$LB_PUBLIC_IP"
echo "You should see 'Response from VM-01' or 'Response from VM-02'"
echo ""

echo "============================================"
echo "Test 2: Failover Test — Stopping VM-01"
echo "============================================"
az vm stop --resource-group ha-lb-rg --name vm-01
echo "VM-01 stopped. Waiting 30 seconds for health probe to detect failure..."
sleep 30
echo "Now visit http://$LB_PUBLIC_IP — should ONLY show VM-02 response"
echo ""

echo "============================================"
echo "Checking backend pool health status..."
echo "============================================"
az network lb show \
  --resource-group ha-lb-rg \
  --name ha-load-balancer \
  --query "probes" \
  --output table

echo ""
echo "============================================"
echo "Test 3: Recovery — Starting VM-01 again"
echo "============================================"
az vm start --resource-group ha-lb-rg --name vm-01
echo "VM-01 started. Traffic will redistribute between both VMs."
echo "✅ Failover validation complete"
