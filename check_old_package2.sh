#!/bin/bash
echo "=====DPKG LIST====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'dpkg -l 2>/dev/null | grep -i dynamic'
echo "=====ALL DYLIBS IN TWEAKINJECT====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'ls -la /var/jb/usr/lib/TweakInject/'
echo "=====ALL DYLIBS IN MOBILESUBSTRATE====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'ls -la /var/jb/Library/MobileSubstrate/DynamicLibraries/'
echo "=====DPKG INFO DIR====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'ls -la /var/jb/var/lib/dpkg/info/ 2>/dev/null | grep -i dynamic'
echo "=====DPKG STATUS====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'cat /var/jb/var/lib/dpkg/status 2>/dev/null | grep -A 10 "Package: com.recreated.dynamicstage"'
echo "=====DPKG LIST FILE====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'ls /var/jb/var/lib/dpkg/info/com.recreated.dynamicstage.list 2>/dev/null && cat /var/jb/var/lib/dpkg/info/com.recreated.dynamicstage.list 2>/dev/null'
