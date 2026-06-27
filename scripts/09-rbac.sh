#!/bin/bash
# ============================================
# Step 9: Configure RBAC (Least Privilege)
# ============================================
# Assigns Network Contributor role scoped to this Resource Group only.
# This means the user can manage networking resources (LB, VNet, public IPs)
# without access to compute, storage, or other subscriptions.
# Principle of least privilege — minimum permissions required.

SUBSCRIPTION_ID="10af7bd3-75bc-4073-b243-665f79274ee6"
USER_OBJECT_ID="38e05305-d628-4e34-90c8-8d2e5520bb55"

az role assignment create \
  --assignee $USER_OBJECT_ID \
  --role "Network Contributor" \
  --scope /subscriptions/$SUBSCRIPTION_ID/resourceGroups/ha-lb-rg

echo "✅ RBAC role assigned successfully"
echo "Role: Network Contributor"
echo "Scope: Resource Group ha-lb-rg only (least privilege)"
