#!/bin/bash
# 1. Prepare environment
export THEOS=/opt/theos
export PATH="/opt/theos/bin:$PATH"
export TARGET_CODESIGN="/opt/theos/toolchain/linux/iphone/bin/ldid"
# Using -S is required for entitlements, but we need to ensure the ABI is patched first
export TARGET_CODESIGN_FLAGS="-S"
cd /home/theosuser/newstage-build

# 2. Patch the arm64e ABI before signing
# The original pipeline used newabi.py, let's re-enable it but with our fix
sed -i 's/^#	@python3 $(THEOS_PROJECT_DIR)\/tools\/newabi.py/	@python3 $(THEOS_PROJECT_DIR)\/tools\/newabi.py/' Makefile

# 3. Build the package
make clean
make package 2>&1 | tail -80
