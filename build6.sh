#!/bin/bash
# Clean previous build artifacts
rm -rf /home/theosuser/newstage-build
# Copy source without .theos build directory
rsync -av --exclude='.theos' --exclude='packages' --exclude='*.deb' /mnt/c/Users/Xx420/newstage/ /home/theosuser/newstage-build/
cd /home/theosuser/newstage-build
export THEOS=/opt/theos
export PATH="/opt/theos/bin:$PATH"
export TARGET_CODESIGN="/opt/theos/toolchain/linux/iphone/bin/ldid"
export TARGET_CODESIGN_FLAGS=""
# Disable newabi.py by commenting out the python line in Makefile
sed -i 's/^	@python3 $(THEOS_PROJECT_DIR)\/tools\/newabi.py/#	@python3 $(THEOS_PROJECT_DIR)\/tools\/newabi.py/' Makefile
make package 2>&1 | tail -60