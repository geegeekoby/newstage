#!/bin/bash
echo "=====TWEAKINJECT====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'ls -la /var/jb/usr/lib/TweakInject/ | grep -i dynamic'
echo "=====MOBILESUBSTRATE====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'ls -la /var/jb/Library/MobileSubstrate/DynamicLibraries/ | grep -i dynamic'
echo "=====ALL DYLIBS====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'find /var/jb -iname "*dynamicstage*" 2>/dev/null | grep -v Proc | grep -v Trash'
echo "=====SYS TWEAKINJECT====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'ls -la /System/Library/VideoCodecs/lib/TweakInject/ 2>/dev/null | grep -i dynamic'
