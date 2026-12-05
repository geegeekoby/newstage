#!/bin/bash
echo "=====DPKG STATUS====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'dpkg -l 2>/dev/null | grep -i dynamic'
echo "=====TWEAKINJECT ALL DYNAMIC====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'ls -la /var/jb/usr/lib/TweakInject/ | grep -i dynamic'
echo "=====MOBILESUBSTRATE ALL DYNAMIC====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'ls -la /var/jb/Library/MobileSubstrate/DynamicLibraries/ | grep -i dynamic'
echo "=====SYS VIDEOCODECS TWEAKINJECT====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'ls -la /System/Library/VideoCodecs/lib/TweakInject/ 2>/dev/null | grep -i dynamic'
echo "=====JBROOT TWEAKINJECT====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'ls -la /private/var/containers/Bundle/Application/.jbroot-22B0625CFC717756/usr/lib/TweakInject/ 2>/dev/null | grep -i dynamic'
echo "=====PREFERENCELOADER====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'ls -la /var/jb/Library/PreferenceLoader/Preferences/DynamicStage/ 2>/dev/null'
echo "=====APP SUPPORT====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'ls -la /var/jb/Library/Application\ Support/DynamicStage/ 2>/dev/null'
echo "=====TRACE LOG====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'tail -25 /var/tmp/com.recreated.dynamicstage.trace.log'
