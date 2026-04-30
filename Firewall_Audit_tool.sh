#!/bin/bash

echo "======================================"
echo "        FIREWALL AUDIT TOOL"
echo "======================================"


safe_ports=(22 80 443)
dangerous_ports=(3306 23 21)

echo "[1] Checking Firewall Status..."

if systemctl is-active --quiet firewalld || systemctl is-active --quiet ufw; then
    echo "Firewall Status: ACTIVE"
else
    echo "Firewall Status: INACTIVE"
fi

echo "[2] Checking Open Ports..."


open_ports=$(ss -tuln | awk 'NR>1 {split($5,a,":"); print a[length(a)]}' | sort -n | uniq)

for port in $open_ports
do
    case $port in
        22)
            echo "Port 22  : OPEN (SSH)"
            ;;
        80)
            echo "Port 80  : OPEN (HTTP)"
            ;;
        443)
            echo "Port 443 : OPEN (HTTPS)"
            ;;
        3306)
            echo "Port 3306: OPEN (MySQL)"
            ;;
        *)
            echo "Port $port : OPEN"
            ;;
    esac
done

echo ""
echo "[3] Checking Blocked Ports..."

for port in "${safe_ports[@]}" "${dangerous_ports[@]}"
do
    if echo cl"$open_ports" | grep -wq "$port"; then
        :
    else
        echo "Port $port : BLOCKED"
    fi
done


echo "[4] Checking Dangerous Ports..."

for port in "${dangerous_ports[@]}"
do
    if echo "$open_ports" | grep -wq "$port"; then
        echo "WARNING: Dangerous Port $port is OPEN"
    fi
done
