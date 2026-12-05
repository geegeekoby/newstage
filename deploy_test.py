#!/usr/bin/env python3
import paramiko, sys, time

DEVICE = '192.168.68.51'
USER = 'mobile'
PASS = 'alpine'

def test_ssh():
    ssh = paramiko.SSHClient()
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    try:
        print(f"Connecting to {DEVICE} as {USER}...")
        ssh.connect(DEVICE, username=USER, password=PASS, timeout=15, banner_timeout=15)
        print("Connected!")
        stdin, stdout, stderr = ssh.exec_command("echo test && whoami && pwd")
        print("STDOUT:", stdout.read().decode())
        print("STDERR:", stderr.read().decode())
        ssh.close()
        return True
    except Exception as e:
        print(f"Failed: {e}")
        return False

if __name__ == '__main__':
    test_ssh()