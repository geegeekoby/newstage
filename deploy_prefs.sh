#!/bin/bash
# Create directories that were removed by deb purge
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'mkdir -p /var/jb/Library/PreferenceLoader/Preferences/DynamicStage'
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'mkdir -p "/var/jb/Library/Application Support/DynamicStage"'
echo "===DIRS_CREATED==="
# Deploy PreferenceLoader prefs + icons
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/layout/Library/PreferenceLoader/Preferences/DynamicStage/DynamicStage.plist' root@192.168.68.51:/var/jb/Library/PreferenceLoader/Preferences/DynamicStage/DynamicStage.plist
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/layout/Library/PreferenceLoader/Preferences/DynamicStage/icon.png' root@192.168.68.51:/var/jb/Library/PreferenceLoader/Preferences/DynamicStage/icon.png
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/layout/Library/PreferenceLoader/Preferences/DynamicStage/icon@2x.png' root@192.168.68.51:/var/jb/Library/PreferenceLoader/Preferences/DynamicStage/icon@2x.png
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/layout/Library/PreferenceLoader/Preferences/DynamicStage/icon@3x.png' root@192.168.68.51:/var/jb/Library/PreferenceLoader/Preferences/DynamicStage/icon@3x.png
echo "===PREFS_DEPLOY_DONE==="
# Deploy defaults.plist
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/layout/Library/Application Support/DynamicStage/defaults.plist' root@192.168.68.51:'/var/jb/Library/Application Support/DynamicStage/defaults.plist'
echo "===DEFAULTS_DEPLOY_DONE==="
