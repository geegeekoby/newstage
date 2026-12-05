#!/bin/bash
set -e

echo "=== Installing libicu66 ==="
cd /tmp
curl -s -L "http://archive.ubuntu.com/ubuntu/pool/main/i/icu/libicu66_66.1-2ubuntu2.1_amd64.deb" -o libicu66.deb
file libicu66.deb
dpkg -x libicu66.deb /tmp/libicu66_extract
ls /tmp/libicu66_extract/usr/lib/x86_64-linux-gnu/libicu* 2>/dev/null

# Copy libicuuc.so.66 and libicui18n.so.66
if [ -f /tmp/libicu66_extract/usr/lib/x86_64-linux-gnu/libicuuc.so.66 ]; then
  cp /tmp/libicu66_extract/usr/lib/x86_64-linux-gnu/libicuuc.so.66 /usr/lib/x86_64-linux-gnu/libicuuc.so.66
  echo "libicuuc.so.66 installed"
fi
if [ -f /tmp/libicu66_extract/usr/lib/x86_64-linux-gnu/libicui18n.so.66 ]; then
  cp /tmp/libicu66_extract/usr/lib/x86_64-linux-gnu/libicui18n.so.66 /usr/lib/x86_64-linux-gnu/libicui18n.so.66
  echo "libicui18n.so.66 installed"
fi

ldconfig

echo "=== Testing clang ==="
/root/theos/toolchain/linux/iphone/bin/clang --version 2>&1 | head -2