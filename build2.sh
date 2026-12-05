#!/bin/bash
export THEOS=/opt/theos
export PATH="/opt/theos/bin:$PATH"
export TARGET_CODESIGN="/opt/theos/toolchain/linux/iphone/bin/ldid"
export TARGET_CODESIGN_FLAGS="-S"
cd /mnt/c/Users/Xx420/newstage
make package 2>&1 | tail -80