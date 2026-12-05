#!/usr/bin/env python3
import paramiko

DEVICE = '192.168.68.51'
USER = 'mobile'
PASS = 'alpine'

def full_uninstall():
    ssh = paramiko.SSHClient()
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    ssh.connect(DEVICE, username=USER, password=PASS, timeout=15)
    
    print("Uninstalling com.recreated.dynamicstage...")
    chan = ssh.get_transport().open_session()
    chan.exec_command('sudo -S -p "" dpkg -r com.recreated.dynamicstage')
    chan.send(PASS + '\n')
    chan.shutdown_write()
    print("dpkg remove:", chan.recv_exit_status())
    
    print("Cleaning up leftover files...")
    # Clean all locations found previously
    cleanup_cmd = "sudo -S -p '' rm -rf /var/jb/Library/MobileSubstrate/DynamicLibraries/DynamicStage* /var/jb/Library/Application\\ Support/DynamicStage /var/mobile/Library/Preferences/com.recreated.dynamicstage.plist /var/mobile/.dynamicstage-*"
    chan = ssh.get_transport().open_session()
    chan.exec_command(cleanup_cmd)
    chan.send(PASS + '\n')
    chan.shutdown_write()
    print("Cleanup status:", chan.recv_exit_status())
    
    ssh.close()

if __name__ == '__main__':
    full_uninstall()