#!/bin/bash

output_file="ips.txt"
allowed_ip="172.31.24.70"


# Extract IP addresses from lines, get unique ones, and save to output_file
grep 1:2:1 /var/log/snort/alert | grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' | sort -u > "$output_file"

echo "Extracted IPs saved to $output_file"

# Loop through IPs and block with ufw except allowed_ip
while IFS= read -r ip; do
  if [[ "$ip" != "$allowed_ip" ]]; then
    echo "Blocking IP: $ip"
    sudo ufw deny from "$ip"
  else
    echo "Skipping allowed IP: $ip"
  fi
done < "$output_file"

sudo ufw enable
sudo ufw reload
sudo ufw status verbose
