#!/usr/bin/env python3
import paramiko

DEVICE = '192.168.68.51'
USER = 'mobile'
PASS = 'alpine'

def check_and_fix_prefs():
    ssh = paramiko.SSHClient()
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    ssh.connect(DEVICE, username=USER, password=PASS, timeout=15)
    
    # Check preferences
    print("=== Checking DynamicStage preferences ===")
    stdin, stdout, stderr = ssh.exec_command("cat /var/mobile/Library/Preferences/com.recreated.dynamicstage.plist 2>/dev/null || echo 'No pref file'")
    print(stdout.read().decode())
    
    # Check the marker file
    print("\n=== Checking style823 marker ===")
    stdin, stdout, stderr = ssh.exec_command("ls -la /var/mobile/.dynamicstage-style823-* 2>/dev/null || echo 'No marker'")
    print(stdout.read().decode())
    
    # Force enable style823 by writing the marker
    print("\n=== Forcing style823 marker ===")
    cmd = 'sudo -S -p "" touch /var/mobile/.dynamicstage-style823-showing'
    chan = ssh.get_transport().open_session()
    chan.exec_command(cmd)
    chan.send(PASS + '\n')
    chan.shutdown_write()
    print("Marker written, status:", chan.recv_exit_status())
    chan.close()
    
    # Check if we can find the feature toggles
    print("\n=== Looking for style823 off file ===")
    stdin, stdout, stderr = ssh.exec_command("ls -la /var/mobile/.dynamicstage-style823-off 2>/dev/null || echo 'No off file'")
    print(stdout.read().decode())
    
    ssh.close()

if __name__ == '__main__':
    check_and_fix_prefs()