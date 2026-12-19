#!/bin/bash
for h in gotify forgejo bookstack nextcloud wiki stuff huginn home-assistant arcane ai router onebeak; do
 (host=$h.maro314o.qzz.io; path=/; case $h in nextcloud) path=/status.php;; onebeak) path=/mcp/classeviva;; esac
 curl --max-time 12 -sS --resolve "$host:443:192.168.10.2" -o /dev/null -w "$h %{http_code}\n" "https://$host$path") &
done
wait
