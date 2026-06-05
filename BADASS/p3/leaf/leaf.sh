#!/bin/bash

HOSTNAME=$(hostname)

if [  "$HOSTNAME" == "leaf_vburton-1" ]; then
    ip link set eth0 up
    ip link set eth1 up
    ip addr add 1.1.1.2/32 dev lo
    ip addr add 10.1.1.1/30 dev eth1
    ip link add name br0 type bridge
    ip link set br0 type bridge vlan_filtering 0
    ip link set br0 up
    ip link add vxlan10 type vxlan id 10 dstport 4789 local 1.1.1.2 nolearning
    ip link set vxlan10 master br0
    ip link set vxlan10 up
    ip link set eth0 master br0
    cat /frr/conf/leaf_frr.conf > /etc/frr/frr.conf
elif [  "$HOSTNAME" == "leaf_vburton-2" ]; then
    ip link set eth0 up
    ip link set eth1 up
    ip addr add 1.1.1.3/32 dev lo
    ip addr add 10.1.1.5/30 dev eth1
    ip link add name br0 type bridge
    ip link set br0 type bridge vlan_filtering 0
    ip link set br0 up
    ip link add vxlan10 type vxlan id 10 dstport 4789 local 1.1.1.3 nolearning
    ip link set vxlan10 master br0
    ip link set vxlan10 up
    ip link set eth0 master br0
    cat /frr/conf/leaf_frr.conf > /etc/frr/frr.conf
elif [  "$HOSTNAME" == "leaf_vburton-3" ]; then
    ip link set eth0 up
    ip link set eth1 up
    ip addr add 1.1.1.4/32 dev lo
    ip addr add 10.1.1.9/30 dev eth1
    ip link add name br0 type bridge
    ip link set br0 type bridge vlan_filtering 0
    ip link set br0 up
    ip link add vxlan10 type vxlan id 10 dstport 4789 local 1.1.1.4 nolearning
    ip link set vxlan10 master br0
    ip link set vxlan10 up
    ip link set eth0 master br0
    cat /frr/conf/leaf_frr.conf > /etc/frr/frr.conf
fi