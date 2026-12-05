#!/bin/bash
sshpass -p 'alpine' ssh root@192.168.68.51 '/var/jb/usr/bin/sbreload 2>&1; echo "EXIT: $?"'
