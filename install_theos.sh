#!/bin/bash
set -e
apt-get update
apt-get install -y fakeroot git perl clang unzip curl
# ldid already installed above
export THEOS=~/theos
mkdir -p "$THEOS/toolchain/linux/iphone" "$THEOS/sdks"
curl -L -s https://github.com/sbingner/llvm-project/releases/latest/download/linux-ios-arm64e-clang-toolchain.tar.lzma -o /tmp/toolchain.tar.lzma
tar -I lzma -xf /tmp/toolchain.tar.lzma -C "$THEOS/toolchain/linux/iphone" --strip-components=1
curl -L -s https://github.com/theos/sdks/archive/refs/heads/master.zip -o /tmp/sdks.zip
unzip -q -o /tmp/sdks.zip -d /tmp/sdks_extracted
cp -r /tmp/sdks_extracted/sdks-master/*.sdk "$THEOS/sdks/"
rm -rf /tmp/toolchain.tar.lzma /tmp/sdks.zip /tmp/sdks_extracted
echo 'export THEOS=~/theos' >> ~/.bashrc
echo "Theos + iOS SDK ready!"