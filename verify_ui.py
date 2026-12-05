#!/usr/bin/env python3
import paramiko

DEVICE = '192.168.68.51'
USER = 'mobile'
PASS = 'alpine'

def check_tweak_ui():
    ssh = paramiko.SSHClient()
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    ssh.connect(DEVICE, username=USER, password=PASS, timeout=15)
    
    cmd = 'sudo -S -p "" cycript -p SpringBoard -e "[UIApp keyWindow] recursiveDescription"'
    
    chan = ssh.get_transport().open_session()
    chan.exec_command(cmd)
    chan.send(PASS + '\n')
    chan.shutdown_write()
    
    # Read as bytes and decode
    output = chan.recv(65536).decode('utf-8', errors='ignore')
    chan.close()
    
    features = ["DSStageShelfView", "DSStageManager", "DynamicStage"]
    found = [f for f in features if f in output]
    
    print(f"UI Hierarchy Scan: Found features: {found}")
    ssh.close()

if __name__ == '__main__':
    check_tweak_ui()