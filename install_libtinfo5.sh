#!/bin/bash
cd /tmp
curl -s -L "http://archive.ubuntu.com/ubuntu/pool/main/n/ncurses/libtinfo5_6.1-1ubuntu1_amd64.deb" -o libtinfo5.deb
dpkg -x libtinfo5.deb /tmp/libtinfo5_extract
cp /tmp/libtinfo5_extract/lib/x86_64-linux-gnu/libtinfo.so.5* /usr/lib/x86_64-linux-gnu/
ldconfig
ls -la /usr/lib/x86_64-linux-gnu/libtinfo*