#!/bin/bash
curl -s "http://archive.ubuntu.com/ubuntu/pool/main/n/ncurses/" | grep -o 'libtinfo5_[0-9][^<"]*_amd64\.deb' | sort -u
