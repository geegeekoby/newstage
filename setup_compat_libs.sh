#!/bin/bash
set -e

echo "=== Installing libtinfo5 ==="
cd /tmp
curl -s -L "http://archive.ubuntu.com/ubuntu/pool/main/n/ncurses/libtinfo5_6.1-1ubuntu1_amd64.deb" -o libtinfo5.deb
dpkg -x libtinfo5.deb /tmp/libtinfo5_extract
# Copy only the .5 library, not overwriting .6
if [ -f /tmp/libtinfo5_extract/lib/x86_64-linux-gnu/libtinfo.so.5 ]; then
  cp /tmp/libtinfo5_extract/lib/x86_64-linux-gnu/libtinfo.so.5 /usr/lib/x86_64-linux-gnu/libtinfo.so.5
  echo "libtinfo.so.5 installed"
fi
ldconfig

echo "=== Installing libxml2 with soname 2 ==="
cd /tmp
curl -s -L "http://archive.ubuntu.com/ubuntu/pool/main/libx/libxml2/libxml2_2.9.10+dfsg-5_amd64.deb" -o libxml2_focal.deb
dpkg -x libxml2_focal.deb /tmp/libxml2_focal
# Copy only libxml2.so.2, keeping the .16 symlinks intact
if [ -f /tmp/libxml2_focal/usr/lib/x86_64-linux-gnu/libxml2.so.2 ]; then
  cp /tmp/libxml2_focal/usr/lib/x86_64-linux-gnu/libxml2.so.2 /usr/lib/x86_64-linux-gnu/libxml2.so.2
  echo "libxml2.so.2 installed"
fi
ldconfig

echo "=== Installing libicu with soname 66 ==="
cd /tmp
# Install libicu70 from Ubuntu 20.04 - get it from the dev package which has the .so symlinks
apt-get update 2>&1 | tail -1
apt-get install -y libicu70 2>&1 | tail -3 || \
  curl -s -L "http://archive.ubuntu.com/ubuntu/pool/main/i/icu4c/libicu70_70.1-2ubuntu3_amd64.deb" -o libicu70.deb 2>&1 || echo "Trying alternatives..."

# If above failed, create symlinks from available version
if [ ! -f /usr/lib/x86_64-linux-gnu/libicuuc.so.66 ]; then
  # Find and symlink the available ICU .66 or .70
  for f in /usr/lib/x86_64-linux-gnu/libicuuc.so.*; do
    base=$(basename $f)
    # Extract major version number
    ver_num="${base#libicuuc.so.}"
    echo "Found ICU version: $ver_num"
    # If it's .70, symlink to .66
    if [ "$ver_num" = "70" ] || [ "$ver_num" = "78" ]; then
      ln -sf "$base" "/usr/lib/x86_64-linux-gnu/libicuuc.so.66"
      ln -sf "${base/i18n/icui18n}" "/usr/lib/x86_64-linux-gnu/libicui18n.so.66"
      echo "Created symlinks for ICU 66"
      break
    fi
  done
fi

ldconfig

echo "=== Verifying clang ==="
/root/theos/toolchain/linux/iphone/bin/clang --version 2>&1 | head -2