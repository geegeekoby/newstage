#!/bin/bash
curl -s "http://archive.ubuntu.com/ubuntu/pool/main/libx/libxml2/" | grep -o 'libxml2_[^<"]*_amd64\.deb' | sort -u