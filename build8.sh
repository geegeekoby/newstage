#!/bin/bash
cd /home/theosuser/newstage-build
# Fix permissions
find . -type d -exec chmod 755 {} \;
find . -type f -exec chmod 644 {} \;
chmod +x tools/*.py
chmod +x *.sh 2>/dev/null || true
chmod +x layout/DEBIAN/postinst layout/DEBIAN/postrm 2>/dev/null || true
export THEOS=/opt/theos
export PATH="/opt/theos/bin:$PATH"
export TARGET_CODESIGN="/opt/theos/toolchain/linux/iphone/bin/ldid"
export TARGET_CODESIGN_FLAGS=""
make package 2>&1 | tail -40