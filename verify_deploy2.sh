#!/bin/bash
sshpass -p 'alpine' ssh root@192.168.68.51 "cat /var/jb/Library/MobileSubstrate/DynamicLibraries/DynamicStageApp.plist; echo ''; dpkg -l com.recreated.dynamicstage 2>&1"