#!/bin/bash
set -e
THEOS=/root/theos
export PATH=$THEOS/toolchain/linux/iphone/bin:/usr/bin:$PATH
export THEOS_SDKS_PATH=$THEOS/sdks
cd /mnt/c/Users/Xx420/newstage
echo "THEOS=$THEOS"
echo "PATH=$PATH"
echo "THEOS_SDKS_PATH=$THEOS_SDKS_PATH"
ls "$THEOS_SDKS_PATH/" | grep -i iphone
echo "---Starting build---"
make clean
THEOS_PACKAGE_SCHEME=rootless make package FINALPACKAGE=1