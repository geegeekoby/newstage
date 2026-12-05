#!/usr/bin/env python3
import paramiko

DEVICE = '192.168.68.51'
USER = 'mobile'
PASS = 'alpine'

def list_installed_files():
    ssh = paramiko.SSHClient()
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    ssh.connect(DEVICE, username=USER, password=PASS, timeout=15)

    print("Listing files matching DynamicStage on device:")
    cmd = "find /var/jb/Library/MobileSubstrate/DynamicLibraries/ -name '*DynamicStage*'"
    stdin, stdout, stderr = ssh.exec_command(cmd)
    print(stdout.read().decode())

    print("Checking SpringBoard crash logs or tweak injection status:")
    cmd2 = "ls -lt /var/mobile/Library/Logs/CrashReporter/ | head -n 10"
    stdin, stdout, stderr = ssh.exec_command(cmd2)
    print(stdout.read().decode())

    ssh.close()

if __name__ == '__main__':
    list_installed_files()