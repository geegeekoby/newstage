#!/bin/bash
set -e
THEOS=/root/theos
mkdir -p "$THEOS/toolchain/linux/iphone" "$THEOS/sdks"

echo "Downloading toolchain..."
curl -L -s https://github.com/sbingner/llvm-project/releases/latest/download/linux-ios-arm64e-clang-toolchain.tar.lzma -o /tmp/toolchain.tar.lzma
tar -I lzma -xf /tmp/toolchain.tar.lzma -C "$THEOS/toolchain/linux/iphone" --strip-components=1
rm -f /tmp/toolchain.tar.lzma

echo "Downloading SDKs..."
curl -L -s https://github.com/theos/sdks/archive/refs/heads/master.zip -o /tmp/sdks.zip
unzip -q -o /tmp/sdks.zip -d /tmp/sdks_extracted
cp -r /tmp/sdks_extracted/sdks-master/*.sdk "$THEOS/sdks/"
rm -rf /tmp/sdks.zip /tmp/sdks_extracted

echo "Verifying..."
ls "$THEOS/toolchain/linux/iphone/bin/clang" && echo "clang OK"
ls "$THEOS/toolchain/linux/iphone/bin/ld" && echo "ld OK"
ls "$THEOS/toolchain/linux/iphone/bin/ldid" && echo "ldid OK"
ls "$THEOS/sdks/" | grep -i iphone && echo "SDKs OK"

echo "Done."