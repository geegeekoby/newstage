#!/usr/bin/env python3
import paramiko

DEVICE = '192.168.68.51'
USER = 'mobile'
PASS = 'alpine'

def find_files():
    ssh = paramiko.SSHClient()
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    ssh.connect(DEVICE, username=USER, password=PASS, timeout=15)
    
    # Search common locations
    stdin, stdout, stderr = ssh.exec_command("find / -name DynamicStage.dylib 2>/dev/null")
    print(stdout.read().decode())
    
    ssh.close()

if __name__ == '__main__':
    find_files()