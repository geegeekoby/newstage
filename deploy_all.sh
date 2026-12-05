#!/bin/bash
# Deploy ALL dylibs + plists + prefs + defaults to TweakInject
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/.theos/_/var/jb/Library/MobileSubstrate/DynamicLibraries/DynamicStage.dylib' root@192.168.68.51:/var/jb/usr/lib/TweakInject/DynamicStage.dylib
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/springboard/DynamicStage.plist' root@192.168.68.51:/var/jb/usr/lib/TweakInject/DynamicStage.plist
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/.theos/_/var/jb/Library/MobileSubstrate/DynamicLibraries/DynamicStageApp.dylib' root@192.168.68.51:/var/jb/usr/lib/TweakInject/DynamicStageApp.dylib
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/app/DynamicStageApp.plist' root@192.168.68.51:/var/jb/usr/lib/TweakInject/DynamicStageApp.plist
echo "===DYLIB_DEPLOY_DONE==="
# Deploy PreferenceLoader prefs + icons
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/layout/Library/PreferenceLoader/Preferences/DynamicStage/DynamicStage.plist' root@192.168.68.51:/var/jb/Library/PreferenceLoader/Preferences/DynamicStage/DynamicStage.plist
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/layout/Library/PreferenceLoader/Preferences/DynamicStage/icon.png' root@192.168.68.51:/var/jb/Library/PreferenceLoader/Preferences/DynamicStage/icon.png
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/layout/Library/PreferenceLoader/Preferences/DynamicStage/icon@2x.png' root@192.168.68.51:/var/jb/Library/PreferenceLoader/Preferences/DynamicStage/icon@2x.png
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/layout/Library/PreferenceLoader/Preferences/DynamicStage/icon@3x.png' root@192.168.68.51:/var/jb/Library/PreferenceLoader/Preferences/DynamicStage/icon@3x.png
echo "===PREFS_DEPLOY_DONE==="
# Deploy defaults.plist
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/layout/Library/Application Support/DynamicStage/defaults.plist' root@192.168.68.51:'/var/jb/Library/Application Support/DynamicStage/defaults.plist'
echo "===DEFAULTS_DEPLOY_DONE==="
