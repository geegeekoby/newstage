#!/bin/bash
sshpass -p 'alpine' scp /home/theosuser/newstage-build/debs/com.recreated.dynamicstage_4.5.920_iphoneos-arm64.deb root@192.168.68.51:/var/mobile/DynamicStage.deb 2>&1
sshpass -p 'alpine' ssh root@192.168.68.51 "dpkg -i /var/mobile/DynamicStage.deb 2>&1 && /var/jb/usr/bin/sbreload 2>&1"
