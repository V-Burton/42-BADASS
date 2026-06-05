#!/bin/bash

HOSTNAME=$(hostname)

if [ "$HOSTNAME" == "host_vburton-1" ]; then
    ip link set eth0 up
    ip addr add 192.168.0.1/24 dev eth0
elif [ "$HOSTNAME" == "host_vburton-2" ]; then
    ip link set eth0 up
    ip addr add 192.168.0.2/24 dev eth0
elif [ "$HOSTNAME" == "host_vburton-3" ]; then
    ip link set eth0 up
    ip addr add 192.168.0.3/24 dev eth0
fi

exec /bin/bash