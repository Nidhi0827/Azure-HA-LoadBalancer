# High Availability Web Application Architecture using Azure Load Balancer

![Azure](https://img.shields.io/badge/Azure-Load%20Balancer-0078D4?style=for-the-badge&logo=microsoft-azure)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)
![Date](https://img.shields.io/badge/Date-February%202026-blue?style=for-the-badge)

## Project Overview

Designed and implemented a highly available web application architecture on Microsoft Azure using Azure Load Balancer. The setup ensures traffic is always routed to healthy VM instances, implements least-privilege access control via RBAC, and was validated through failover and traffic distribution testing.

---

## Architecture

```
                        Internet / Users
                               │
                               ▼
                    ┌─────────────────────┐
                    │   Azure Load         │
                    │   Balancer           │
                    │   20.127.105.144     │
                    │                      │
                    │  Frontend IP config  │
                    │  Health Probe        │
                    │  LB Rule (TCP:80)    │
                    └──────────┬──────────┘
                               │
                    ┌──────────▼──────────┐
                    │    Backend Pool      │
                    │                      │
              ┌─────┴─────┐         ┌─────┴─────┐
              │   VM-01   │         │   VM-02   │
              │ 10.0.1.4  │         │ 10.0.1.5  │
              │  nginx    │         │  nginx    │
              └───────────┘         └───────────┘
                    │                     │
                    └──────────┬──────────┘
                               │
                    ┌──────────▼──────────┐
                    │   Health Probe       │
                    │  HTTP:80/health      │
                    │   every 5 seconds    │
                    └─────────────────────┘
```

---

## Azure Resources Created

| Resource | Name | Details |
|----------|------|---------|
| Resource Group | ha-lb-rg | Location: East US |
| Virtual Network | ha-vnet | Address space: 10.0.0.0/16 |
| Subnet | backend-subnet | Address: 10.0.1.0/24 |
| Public IP | lb-public-ip | 20.127.105.144 (Static, Standard) |
| Load Balancer | ha-load-balancer | SKU: Standard |
| Frontend IP | frontend-config | Linked to public IP |
| Backend Pool | backend-pool | VM-01 + VM-02 |
| Health Probe | http-health-probe | HTTP, port 80, /health, 5s interval |
| LB Rule | http-rule | TCP port 80 → backend pool |
| Availability Set | ha-avset | 2 fault domains, 2 update domains |
| Virtual Machine | vm-01 | Ubuntu 22.04, Standard_D2s_v7 |
| Virtual Machine | vm-02 | Ubuntu 22.04, Standard_D2s_v7 |

---

## Key Components Explained

### 1. Frontend IP Configuration
The entry point for all inbound traffic. Uses a Standard SKU static public IP (20.127.105.144) that maps to load balancing rules. Standard SKU is required for zone redundancy and SLA guarantees.

### 2. Backend Pool
Contains VM-01 and VM-02 attached via their NICs. Only healthy instances (as determined by health probes) receive traffic.

### 3. Health Probe
Polls `HTTP port 80 /health` on each VM every 5 seconds. If a VM fails to respond, the Load Balancer stops sending it traffic within ~10 seconds. Azure probe IP `168.63.129.16` must be allowed in the NSG.

### 4. Load Balancing Rule
Routes TCP port 80 traffic from the frontend IP to the backend pool using a 5-tuple hash (default) to distribute connections across healthy VMs.

### 5. Availability Set
Ensures VM-01 and VM-02 are placed on separate fault domains (separate physical racks) and update domains (not rebooted simultaneously during maintenance).

### 6. RBAC — Least Privilege Access
Assigned `Network Contributor` role scoped to `ha-lb-rg` resource group only. This allows management of networking resources without broader subscription access.

---

## Implementation Steps

### Prerequisites
- Azure CLI 2.87+
- Active Azure subscription
- Git

### Step 1 — Clone this repository
```bash
git clone https://github.com/your-username/azure-ha-load-balancer.git
cd azure-ha-load-balancer
```

### Step 2 — Login to Azure
```bash
az login --use-device-code
az account list --output table
```

### Step 3 — Run scripts in order
```bash
bash scripts/01-resource-group.sh
bash scripts/02-vnet.sh
bash scripts/03-public-ip.sh
bash scripts/04-load-balancer.sh
bash scripts/05-health-probe.sh
bash scripts/06-lb-rule.sh
bash scripts/07-create-vms.sh
bash scripts/08-nginx-setup.sh
bash scripts/09-rbac.sh
bash scripts/10-validate-failover.sh
```

### Step 4 — Cleanup (to avoid charges)
```bash
bash scripts/11-cleanup.sh
```

---

## Failover Validation Results

| Test | Action | Result |
|------|--------|--------|
| Traffic Distribution | Hit LB public IP in browser | ✅ Response from VM-01 or VM-02 |
| Failover | Stopped VM-01 | ✅ Traffic auto-routed to VM-02 |
| Health Probe | VM-01 stopped | ✅ Marked unhealthy within 10s |
| Recovery | Started VM-01 | ✅ Re-entered backend pool automatically |

See [docs/failover-test-results.md](docs/failover-test-results.md) for detailed results.

---

## Key Learnings

- **Standard SKU** is mandatory for production HA — Basic SKU has no zone redundancy or SLA
- **NSG must allow** Azure health probe IP `168.63.129.16` — blocking it makes all VMs appear unhealthy
- **Availability Sets** protect against rack-level failures within a datacenter; Availability Zones protect against entire datacenter failures
- **RBAC scoping** to resource group (not subscription) enforces least-privilege access
- **Health probe threshold** controls how many consecutive failures before a VM is removed from rotation

---

## Technologies Used
- Microsoft Azure
- Azure Load Balancer (Standard SKU)
- Azure Virtual Machines (Ubuntu 22.04)
- Azure Virtual Network
- Azure RBAC
- Azure CLI
- Nginx

---

## Author
**Nidhi Mahajan**  
*Cloud & DevOps Engineer*

---

> ⚠️ **Cost Note:** Standard_D2s_v7 VMs cost approximately ₹12–15/hour each. Delete the resource group after use with `bash scripts/11-cleanup.sh`
