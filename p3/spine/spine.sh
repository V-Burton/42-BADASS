#!/bin/bash

HOSTNAME=$(hostname)

if [ "$HOSTNAME" == "spine_vburton-1" ]; then
    ip link set eth0 up
    ip link set eth1 up
    ip link set eth2 up
    ip addr add 1.1.1.1/32 dev lo
    ip addr add 10.1.1.2/30 dev eth0
    ip addr add 10.1.1.6/30 dev eth1
    ip addr add 10.1.1.10/30 dev eth2
    cat /frr/conf/spine_frr.conf > /etc/frr/frr.conf
fi