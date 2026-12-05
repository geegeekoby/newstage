#!/bin/bash
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'dpkg -l 2>/dev/null | grep -i dynamic'
echo "=====FIND====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'find /var/jb -iname "*dynamicstage*" 2>/dev/null | grep -v Proc'
echo "=====TWEAKINJECT====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'ls -la /var/jb/usr/lib/TweakInject/ | grep -i dynamic'
echo "=====MOBILESUBSTRATE====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'ls -la /var/jb/Library/MobileSubstrate/DynamicLibraries/ | grep -i dynamic'
