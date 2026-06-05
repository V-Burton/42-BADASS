#!/bin/bash

busybox --install
/usr/lib/frr/frrinit.sh start
/routeur.sh

exec /bin/bash