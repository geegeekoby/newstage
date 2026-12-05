#!/bin/bash
cd /tmp
curl -s "http://archive.ubuntu.com/ubuntu/pool/main/i/icu/" | grep -o 'libicu[0-9]*_[^<"]*_amd64\.deb' | sort -u | head -30