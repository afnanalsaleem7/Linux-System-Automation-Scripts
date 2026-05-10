#!/bin/bash
# name of script: argument.sh
#the code shows what process is opend or closed pased on firewall
#student : afnan alsaleem ,ID :432218054
# Check if port number is provided
if [ -z "$1" ]; then
echo "Usage: $0 <port_number>"
exit 1
fi

port=$1

# Validate if input is a number
if ! [[ "$port" =~ ^[0-9]+$ ]]; then
echo "!! Error: Port number must be numeric."
exit 1
fi

# Check if port is open using ss or netstat
if ss -tuln 2>/dev/null | grep -q ":$PORT "; then
echo " Port $PORT is OPEN."
else
echo "!! Port $PORT is CLOSED."
fi
