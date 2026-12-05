#!/bin/bash
cp -r /mnt/c/Users/Xx420/newstage /home/theosuser/newstage-build
cd /home/theosuser/newstage-build
export THEOS=/opt/theos
export PATH="/opt/theos/bin:$PATH"
export TARGET_CODESIGN="/opt/theos/toolchain/linux/iphone/bin/ldid"
export TARGET_CODESIGN_FLAGS=""
# Disable newabi.py temporarily by commenting out the python line
sed -i 's/^	@python3.*newabi.py/#	@python3 $(THEOS_PROJECT_DIR)\/tools\/newabi.py "$(THEOS_STAGING_DIR)"/' Makefile
make package 2>&1 | tail -60