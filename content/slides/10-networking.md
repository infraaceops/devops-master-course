# Slide 10: Networking

## What is Networking?
- Networking connects systems so they can exchange data and resources.
- Encompasses protocols, addressing, routing, switching, and services like DNS and DHCP.

## OSI Model (high level)
1. Physical — cables, radio, hardware
2. Data Link — Ethernet, switches, MAC addresses
3. Network — IP addressing & routing
4. Transport — TCP/UDP, ports
5. Session — connection management
6. Presentation — encoding, encryption
7. Application — HTTP, DNS, SMTP

## IP Addressing & Subnets
- IPv4 vs IPv6
- CIDR notation (e.g., 192.168.1.0/24)
- Subnetting separates networks and controls broadcast domains

## Routing & Switching
- Switches operate at L2, forward by MAC
- Routers operate at L3, forward by IP and route tables
- Default gateway directs traffic outside the local subnet

## TCP vs UDP
- TCP: connection-oriented, reliable (retransmission, ordering)
- UDP: connectionless, low-latency, for DNS, VoIP, streaming

## NAT, PAT and Load Balancing
- NAT translates private IPs to public IPs
- PAT (port address translation) allows many-to-one mapping
- Load balancers distribute traffic for scalability and HA

## DNS & DHCP
- DNS: human-friendly names -> IP addresses; caching and zones
- DHCP: dynamic IP allocation and network configuration

## VLANs & Network Segmentation
- VLANs isolate broadcast domains on the same physical network
- Segment services by trust level for security and performance

## Security & Observability
- Firewalls, ACLs, IDS/IPS, and secure configurations
- Monitoring: flow logs, SNMP, Prometheus exporters, packet capture

## Best Practices
- Use clear IP plan and documentation
- Filter and limit access with least privilege
- Monitor latency, errors, and capacity trends
- Automate provisioning and testing (IaC for networks)

## Resources
- RFCs (e.g., RFC791 IPv4, RFC2460 IPv6)
- Tools: tcpdump, wireshark, iperf, traceroute, nslookup

---

_Presenter notes:_ Use diagrams for OSI layers, subnetting examples, and an architecture showing VLANs, routers, and a load balancer. Keep examples hands-on for labs.
