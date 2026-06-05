#!/bin/bash

busybox --install
/usr/lib/frr/frrinit.sh start

exec /bin/bash