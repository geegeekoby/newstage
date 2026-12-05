#!/bin/bash
echo "=====PURGING OLD PKG====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'dpkg --purge com.recreated.dynamicstage 2>&1'
echo "=====REMOVING OLD SYS FILES====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'rm -f /System/Library/VideoCodecs/lib/TweakInject/DynamicStage.dylib /System/Library/VideoCodecs/lib/TweakInject/DynamicStage.plist 2>&1'
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'rm -f "/private/var/containers/Bundle/Application/.jbroot-22B0625CFC717756/usr/lib/TweakInject/DynamicStage.dylib" "/private/var/containers/Bundle/Application/.jbroot-22B0625CFC717756/usr/lib/TweakInject/DynamicStage.plist" 2>&1'
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'rm -rf "/private/var/containers/Bundle/Application/.jbroot-22B0625CFC717756/Library/Application Support/DynamicStage" 2>&1'
echo "=====VERIFY DPKG====="
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'dpkg -l 2>/dev/null | grep -i dynamic'
