#!/bin/bash
sshpass -p 'alpine' ssh -o StrictHostKeyChecking=no root@192.168.68.51 'mkdir -p "/var/jb/Library/Application Support/DynamicStage"'
sshpass -p 'alpine' scp -o StrictHostKeyChecking=no '/mnt/c/Users/Xx420/newstage/layout/Library/Application Support/DynamicStage/defaults.plist' root@192.168.68.51:'/var/jb/Library/Application Support/DynamicStage/defaults.plist' && echo DEFAULTS_DEPLOYED
