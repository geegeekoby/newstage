#!/bin/bash
echo "=====MOBILE PREFS====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'find /var/mobile/Library/PreferenceLoader -iname "*dynamic*" 2>/dev/null'
echo "=====ALL DYLIBS ON SYSTEM====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'find / -name "DynamicStage*" 2>/dev/null | grep -v Proc'
echo "=====DPKG LIST CONTENTS====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'wc -c /var/jb/var/lib/dpkg/info/com.recreated.dynamicstage.list'
echo "=====SILEO STATUS====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'dpkg -s com.recreated.dynamicstage 2>/dev/null'
