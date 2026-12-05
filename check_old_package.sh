#!/bin/bash
echo "=====DPKG INFO====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'cat /var/jb/var/lib/dpkg/info/com.recreated.dynamicstage.list 2>/dev/null'
echo "=====DPKG STATUS====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'cat /var/jb/var/lib/dpkg/info/com.recreated.dynamicstage.md5sums 2>/dev/null'
echo "=====ALL DYLIBS====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'find /var/jb -name "*.dylib" 2>/dev/null | grep -i stage'
echo "=====ALL PREFS PLISTS====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'find /var/jb/Library/PreferenceLoader -iname "*dynamic*" 2>/dev/null'
