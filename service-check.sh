#!/bin/bash

service=$1

if [ -z "$service" ]; then
    echo "Usage: ./service-check.sh <service-name>"
    exit 1
fi

if systemctl is-active --quiet "$service"; then
    echo "$service is running"
else
    echo "$service is not running - attempting restart"
    sudo systemctl restart "$service"
fi
