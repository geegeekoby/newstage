#!/bin/bash
curl -sL 'https://api.github.com/repos/sbingner/llvm-project/releases' | grep -o '"tag_name": *"[^"]*"' | sed 's/"tag_name": *//' | tr -d '"' | head -10