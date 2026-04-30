#  Firewall Audit Tool

A lightweight and practical Bash-based security auditing tool designed to help system administrators and DevOps engineers validate firewall configurations on Linux systems.
It provides quick visibility into firewall status, open ports, blocked ports, and potentially dangerous services that could expose the system to security threats.

---

## Features

* Check firewall status (UFW / Firewalld)
* Detect all open listening ports
* Identify blocked ports based on predefined lists
* Highlight dangerous ports (e.g., FTP, Telnet, MySQL)
* Fast and minimal with no external dependencies

---

## Technologies Used

* Bash Scripting
* Linux Networking Utilities (`ss`, `awk`, `grep`)
* System Service Management (`systemctl`)

---

##  How It Works

The script performs the following checks:

1. Firewall Status
   Verifies whether `ufw` or `firewalld` service is active on the system

2. Open Ports Detection
   Uses `ss -tuln` to extract all currently listening ports

3. Blocked Ports Check
   Compares predefined safe and dangerous ports against open ports

4. Dangerous Ports Detection
   Flags risky ports that should not be exposed publicly

---

## Usage

### 1. Clone Repository

```bash
git clone https://github.com/your-username/firewall-audit-tool.git
cd firewall-audit-tool
```

### 2. Give Execute Permission

```bash
chmod +x firewall_audit.sh
```

### 3. Run Script

```bash
./firewall_audit.sh
```

---

##  Sample Output

```
======================================
        FIREWALL AUDIT TOOL
======================================

[1] Checking Firewall Status...
Firewall Status: ACTIVE

[2] Checking Open Ports...
Port 22  : OPEN (SSH)
Port 80  : OPEN (HTTP)
Port 443 : OPEN (HTTPS)

[3] Checking Blocked Ports...
Port 21 : BLOCKED
Port 23 : BLOCKED

[4] Checking Dangerous Ports...
WARNING: Dangerous Port 3306 is OPEN
```

---


##  Security Considerations

* Keep only necessary ports open
* Disable unused services
* Regularly audit firewall configurations
* Always ensure firewall service is active

---

## Future Enhancements

* Support for `iptables`
* Export audit results to a file
* Email or alert integration
* Multi-server audit capability

---

## Author

Usman Ghani

---

## ⭐ Support

If this project helped you, consider giving it a star on GitHub.
