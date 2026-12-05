#!/bin/bash
cd /tmp
curl -s -L "http://archive.ubuntu.com/ubuntu/pool/main/libx/libxml2/libxml2_2.9.13+dfsg-1build1_amd64.deb" -o libxml2.deb
file libxml2.deb
dpkg -x libxml2.deb /tmp/libxml2_extract
cp /tmp/libxml2_extract/usr/lib/x86_64-linux-gnu/libxml2.so.2* /usr/lib/x86_64-linux-gnu/
ldconfig
ls -la /usr/lib/x86_64-linux-gnu/libxml2*