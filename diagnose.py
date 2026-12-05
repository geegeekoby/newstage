#!/usr/bin/env python3
import paramiko

DEVICE = '192.168.68.51'
USER = 'mobile'
PASS = 'alpine'

def diagnose_device():
    ssh = paramiko.SSHClient()
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    ssh.connect(DEVICE, username=USER, password=PASS, timeout=15)

    # 1. Check if the tweak dylib is loaded in SpringBoard
    print("Checking if DynamicStage.dylib is loaded in SpringBoard...")
    cmd = "sudo -S -p '' launchctl print system | grep -i DynamicStage || ps aux | grep 'SpringBoard'"
    
    stdin, stdout, stderr = ssh.exec_command(cmd)
    stdin.write(PASS + '\n')
    stdin.flush()
    print("Process/Loaded check output:", stdout.read().decode())

    # 2. Check for recent DynamicStage error logs
    print("\nChecking recent logs for DynamicStage errors...")
    ssh.exec_command("grep 'DynamicStage' /var/log/syslog | tail -n 20 > /tmp/ds_logs.txt")
    sftp = ssh.open_sftp()
    with sftp.open('/tmp/ds_logs.txt', 'r') as f:
        print(f.read().decode())
    sftp.close()

    # 3. Check if preference files exist and are being updated
    print("\nChecking preference files...")
    stdin, stdout, stderr = ssh.exec_command("ls -l /var/mobile/Library/Preferences/com.recreated.dynamicstage.plist")
    print(stdout.read().decode())

    ssh.close()

if __name__ == '__main__':
    diagnose_device()