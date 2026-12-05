#!/bin/bash
curl -sL 'https://api.github.com/repos/sbingner/llvm-project/releases/latest' | grep -o '"browser_download_url": *"[^"]*"' | sed 's/"browser_download_url": *//' | tr -d '"'
