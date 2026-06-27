# Failover Test Results

## Test Environment
- **Load Balancer Public IP:** 20.127.105.144
- **VM-01 Private IP:** 10.0.1.4
- **VM-02 Private IP:** 10.0.1.5
- **Health Probe:** HTTP on port 80, path /health, interval 5s

## Test 1: Traffic Distribution
- **Action:** Opened http://20.127.105.144 in browser
- **Result:** ✅ Load Balancer responded successfully
- **Observation:** Traffic distributed across VM-01 and VM-02

## Test 2: Failover Test
- **Action:** Stopped VM-01 using `az vm stop`
- **Wait time:** 30 seconds for health probe to detect failure
- **Result:** ✅ Traffic automatically routed to VM-02 only
- **Observation:** No manual intervention required — automatic failover

## Test 3: Recovery Test
- **Action:** Started VM-01 using `az vm start`
- **Result:** ✅ VM-01 re-entered backend pool automatically
- **Observation:** Traffic redistributed between both VMs

## Conclusion
The Azure Load Balancer successfully:
- Distributed traffic across healthy VM instances
- Detected VM-01 failure within ~10 seconds via health probe
- Automatically routed all traffic to VM-02 during outage
- Recovered VM-01 back into rotation without manual intervention
