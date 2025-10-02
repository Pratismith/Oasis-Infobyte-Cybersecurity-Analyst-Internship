# UFW Configuration README

## Overview

This README documents the configuration of Uncomplicated Firewall (UFW) based on the output from `sudo ufw status verbose`. UFW serves as a simplified interface to manage iptables rules on Linux systems, enforcing network security policies. The current setup is active and configured for a secure web server environment, permitting inbound traffic only on essential ports for HTTP, HTTPS, and potentially Kerberos services, while denying all other incoming connections by default.

This configuration supports dual-stack IPv4/IPv6 networking, with low-level logging for monitoring without performance overhead. It is ideal for public-facing servers, such as those behind a CDN like Cloudflare, where minimal exposure is prioritized.

## Configuration Metadata

- **Firewall Status**: Active
- **Ruleset**: IPv4 and IPv6 (handles INPUT, OUTPUT, FORWARD chains via iptables)
- **Logging**: On (low level) with prefix "ufw" – Captures key events (e.g., blocks) in syslog at a reduced rate to prevent log flooding.
- **New Profiles Policy**: Skip – UFW does not auto-apply rules based on application profiles (e.g., for OpenSSH); all rules are manual.
- **Last Updated**: October 02, 2025
- **Intended Environment**: Web hosting with authentication support (e.g., Apache/Nginx on ports 80/443, Kerberos on 88).

## Default Policies

UFW applies these baseline policies to traffic not covered by explicit rules:

| Direction  | Policy  | Description |
|------------|---------|-------------|
| Incoming  | Deny   | Drops all unsolicited inbound packets, enforcing a "whitelist-only" approach for security. |
| Outgoing  | Allow  | Permits all outbound connections, enabling the server to reach external resources (e.g., package repositories). |
| Routed/Forwarded | Disabled | Disables IP forwarding, ensuring the host operates as an endpoint rather than a gateway. |

These policies align with defense-in-depth principles, minimizing unauthorized access risks.

## Explicit Rules

The configuration defines three inbound ALLOW rules for TCP traffic. Rules are evaluated sequentially, and the default policy catches unmatched traffic. No explicit DENY or outbound restrictions are present.

| Destination | Action   | Source          | Protocol | Notes |
|-------------|----------|-----------------|----------|-------|
| 80/tcp     | ALLOW IN | Anywhere       | TCP     | Standard HTTP port; allows unencrypted web requests from any IPv4/IPv6 address. |
| 443/tcp    | ALLOW IN | Anywhere (v6)  | TCP     | HTTPS port; supports TLS-encrypted traffic, with explicit IPv6 allowance (applies to IPv4 implicitly). |
| 88/tcp     | ALLOW IN | Anywhere (v6)  | TCP     | Kerberos authentication (kerberos-sec); permits secure ticket-granting from any IPv6 source (IPv4 implicit). |

- **Source "Anywhere"**: Open to all internet sources; suitable for public services but increases exposure—consider IP restrictions for production.
- **IPv6 Handling**: Rules marked "(v6)" ensure IPv6 compatibility; UFW synchronizes equivalent IPv4 rules unless disabled.
- **Rule Order**: As listed (80 → 443 → 88); insertions (e.g., via `ufw insert`) can reorder for precedence.

## Logging Configuration

- **Level**: Low – Focuses on invalid packets and policy decisions; higher levels (medium/full) log more but may impact performance.
- **Prefix**: "ufw" – Facilitates log filtering, e.g., `sudo journalctl -u ufw` or `grep "ufw" /var/log/syslog`.
- **Storage**: Integrated with systemd-journald or rsyslog; check `/var/log/ufw.log` if configured.
- **Use Case**: Detects reconnaissance (e.g., port scans) or attacks; review periodically with tools like `ufw logging full` for diagnostics.

## Security Analysis

### Strengths
- **Restricted Surface**: Only three ports exposed, reducing vectors for exploits like SQL injection on web apps or Kerberos replay attacks.
- **Encryption Emphasis**: Prioritizes HTTPS (443) for data protection; pair with HSTS headers in web config.
- **Monitoring Built-In**: Low logging provides visibility into threats without resource strain.
- **Compliance**: Meets basic requirements for standards like PCI-DSS or NIST for web servers.

### Risks and Mitigations
- **Global Access**: "Anywhere" invites broad attacks; mitigate by adding source limits: `sudo ufw allow from 192.0.2.0/24 to any port 443`.
- **Port 88 Necessity**: If not using Kerberos (common in AD environments), remove: `sudo ufw delete allow 88/tcp` to eliminate auth-related risks.
- **No Limits**: Lacks rate-limiting against floods; add: `sudo ufw limit 80/tcp` to cap connections.
- **HTTP Fallback**: Port 80 is insecure; configure server redirects (e.g., in .htaccess) to HTTPS.

### Recommendations
1. **Harden Further**:
   - Whitelist admin access: `sudo ufw allow from <admin_IP> to any port 22`.
   - Enable recent/established tracking: Implicit in UFW for stateful inspection.
2. **Verification Steps**:
   - Internal: `sudo ufw status numbered` for rule indices.
   - External: `nmap -p 80,443,88 <host_ip>` to confirm exposure.
   - Raw View: `sudo iptables -L -n -v` for underlying rules.
3. **Maintenance**:
   - Reload: `sudo ufw reload` post-changes.
   - Backup: `sudo ufw show > ufw_config_backup.txt`.
   - Updates: `sudo apt upgrade ufw` (Ubuntu/Debian).
4. **Enhancements**:
   - Integrate Fail2Ban: Auto-ban IPs from logs.
   - Geo-Blocking: Use `iptables` extensions if UFW insufficient.
   - Audit: Run `ufw --dry-run allow 22/tcp` to simulate additions.

## Deployment Instructions

To apply this configuration:

1. **Install UFW**: `sudo apt update && sudo apt install ufw`.
2. **Set Defaults**: 
   ```
   sudo ufw default deny incoming
   sudo ufw default allow outgoing
   ```
3. **Add Rules**:
   ```
   sudo ufw allow 80/tcp
   sudo ufw allow 443/tcp
   sudo ufw allow 88/tcp
   ```
4. **Logging**: `sudo ufw logging low`.
5. **Enable**: `sudo ufw enable` (prompts for confirmation).
6. **Verify**: `sudo ufw status verbose`.

For reset: `sudo ufw reset --force` (destructive; backs up first).

## Troubleshooting

- **Inactive Status**: `sudo ufw enable`; check `systemctl status ufw`.
- **Rule Conflicts**: Use `sudo ufw show added` for pending rules.
- **IPv6 Mismatch**: Edit `/etc/default/ufw` (IPV6=yes) and reload.
- **No Logs**: Ensure rsyslog: `sudo systemctl start rsyslog`.

This setup provides a robust foundation; tailor based on threat model. For raw exports, use `sudo ufw show raw`.