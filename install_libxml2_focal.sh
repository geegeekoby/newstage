#!/bin/bash
cd /tmp
curl -s -L "http://archive.ubuntu.com/ubuntu/pool/main/libx/libxml2/libxml2_2.9.10+dfsg-5ubuntu0.20.04.10_amd64.deb" -o libxml2_focal.deb
file libxml2_focal.deb
dpkg -x libxml2_focal.deb /tmp/libxml2_focal
cp /tmp/libxml2_focal/usr/lib/x86_64-linux-gnu/libxml2.so.2* /usr/lib/x86_64-linux-gnu/
ldconfig
ls -la /usr/lib/x86_64-linux-gnu/libxml2*