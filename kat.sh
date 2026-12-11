#!/bin/bash

echo "===== SAVED WIFI NETWORKS ====="

nmcli -t -f NAME,TYPE connection show | while IFS=: read -r name type
do
    if [ "$type" = "802-11-wireless" ]
    then
        echo "WiFi Network: $name"
    fi
done

echo ""
echo "WiFi network listing completed!"
echo "Check your authorized Linux network settings"
echo "to view or manage saved passwords."
