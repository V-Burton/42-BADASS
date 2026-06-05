#!/bin/bash

HOSTNAME=$(hostname)

if [ "$HOSTNAME" == "routeur_vburton-1" ]; then
    ip link set eth1 up
    ip addr add 10.0.0.1/24 dev eth1
    ip link add vxlan10 type vxlan id 10 dev eth1 remote 10.0.0.2 dstport 4789
    ip link set vxlan10 up
    ip link add br0 type bridge
    ip link set br0 up
    ip link set eth0 up
    ip link set eth0 master br0
    ip link set vxlan10 master br0
elif [  "$HOSTNAME" == "routeur_vburton-2" ]; then
    ip link set eth1 up
    ip addr add 10.0.0.2/24 dev eth1
    ip link add vxlan10 type vxlan id 10 dev eth1 remote 10.0.0.1 dstport 4789
    ip link set vxlan10 up
    ip link add br0 type bridge
    ip link set br0 up
    ip link set eth0 up
    ip link set eth0 master br0
    ip link set vxlan10 master br0
fi