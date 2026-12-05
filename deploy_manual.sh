#!/bin/bash
# Deploy freshly built dylibs + plists manually to TweakInject (Nathan LR rootless path)
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/.theos/_/var/jb/Library/MobileSubstrate/DynamicLibraries/DynamicStage.dylib' root@192.168.68.51:/var/jb/usr/lib/TweakInject/DynamicStage.dylib
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/springboard/DynamicStage.plist' root@192.168.68.51:/var/jb/usr/lib/TweakInject/DynamicStage.plist
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/.theos/_/var/jb/Library/MobileSubstrate/DynamicLibraries/DynamicStageApp.dylib' root@192.168.68.51:/var/jb/usr/lib/TweakInject/DynamicStageApp.dylib
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/app/DynamicStageApp.plist' root@192.168.68.51:/var/jb/usr/lib/TweakInject/DynamicStageApp.plist
echo "MANUAL_DEPLOY_DONE"
