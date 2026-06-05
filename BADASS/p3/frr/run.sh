#!/bin/bash

busybox --install
/usr/lib/frr/frrinit.sh start
if [[ "$HOSTNAME" == leaf* ]]; then
    /frr/conf/leaf.sh
elif [[ "$HOSTNAME" == spine* ]]; then
    /frr/conf/spine.sh
else
    echo "Unknown hostname: $HOSTNAME"
    exit 1
fi
service frr restart

exec /bin/bash