# Lab 3 Exercises: Networking (Hands-on)

## Part A — Environment (Docker topology)
We'll use Docker to create an isolated network topology with three containers: client, router (using a container running FRRouting or `iptables`), and server.

1. Create a working directory and a `docker-compose.yml`:
   - `client` and `server` use the `alpine` image with `iproute2` and `busybox` utilities.
   - `router` uses `frrouting/frr` (or `ubuntu` with `iptables` and `quagga`/`frr`).

Example `docker-compose.yml` (simplified):

```yaml
version: '3.8'
services:
  router:
    image: ubuntu:22.04
    privileged: true
    command: sleep infinity
    networks:
      netA:
        ipv4_address: 10.10.1.1
      netB:
        ipv4_address: 10.10.2.1
  client:
    image: alpine
    command: sleep infinity
    networks:
      netA:
        ipv4_address: 10.10.1.10
  server:
    image: alpine
    command: sleep infinity
    networks:
      netB:
        ipv4_address: 10.10.2.10

networks:
  netA:
    driver: bridge
    ipam:
      config:
        - subnet: 10.10.1.0/24
  netB:
    driver: bridge
    ipam:
      config:
        - subnet: 10.10.2.0/24
```

2. Start the topology:
   ```powershell
   docker-compose up -d
   ```

3. Install utilities in containers (example for `client`):
   ```powershell
   docker exec -it <client-container> sh -c "apk add --no-cache iproute2 iputils tcpdump bind-tools"
   ```

## Part B — IP addressing & subnetting
1. Verify IP addresses inside containers using `ip addr`.
2. From `client`, ping `server` (should fail before routing configured).
3. Enable IP forwarding on `router` and configure NAT if needed.

Commands (on `router`):
```bash
sysctl -w net.ipv4.ip_forward=1
iptables -t nat -A POSTROUTING -o eth1 -j MASQUERADE
```

## Part C — Routing
1. Add static routes on `client` and `server` to reach opposite subnet via `router`.
2. Verify with `ip route` and test connectivity with `ping` and `traceroute`.

Example (on client):
```bash
ip route add 10.10.2.0/24 via 10.10.1.1
```

## Part D — DNS & DHCP
1. Run a lightweight DNS server (e.g., `bind9` in a container) and configure `client` to use it.
2. Optionally run `isc-dhcp-server` in a container and configure dynamic IP assignment.

## Part E — VLANs & segmentation
(If using VMs or physical switches)
1. Create VLAN interfaces on a Linux host: `ip link add link eth0 name eth0.10 type vlan id 10`
2. Assign IPs and test isolation between VLANs.

## Part F — Observability & Troubleshooting
1. Capture traffic with `tcpdump` on `router`:
   ```bash
   tcpdump -i any -n host 10.10.1.10 or host 10.10.2.10 -w capture.pcap
   ```
2. Use `wireshark` to inspect `capture.pcap`.
3. Use `ss`, `netstat`, and `iptables -L` to inspect sockets and firewall rules.

## Bonus exercises
- Implement OSPF between routers using FRRouting (`frr`) in containers.
- Set up a software load balancer (`haproxy`) in front of multiple `server` containers.
- Simulate network latency and packet loss using `tc`.

## Cleanup
```powershell
docker-compose down --volumes --remove-orphans
```

---

_Presenter notes:_ Walk students through setting up static routes first, then NAT, then services. Encourage packet capture analysis to show TCP handshake and DNS queries.
