#!/usr/bin/env python3
import paramiko

DEVICE = '192.168.68.51'
USER = 'mobile'
PASS = 'alpine'

def remove_remaining():
    ssh = paramiko.SSHClient()
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    ssh.connect(DEVICE, username=USER, password=PASS, timeout=15)
    
    # Clean specifically the bundles found
    cmd = "sudo -S -p '' rm -rf /private/var/mobile/Library/Filza/.Trash.metadata/DynamicStage.dylib /private/var/mobile/Library/Filza/.Trash/DynamicStage.dylib /private/var/mobile/Containers/Shared/AppGroup/.jbroot-22B0625CFC717756/var/mobile/Library/pkgmirror/Library/MobileSubstrate/DynamicLibraries/DynamicStage.dylib /private/var/containers/Bundle/Application/.jbroot-22B0625CFC717756/usr/lib/TweakInject/DynamicStage.dylib"
    chan = ssh.get_transport().open_session()
    chan.exec_command(cmd)
    chan.send(PASS + '\n')
    chan.shutdown_write()
    print("Removal status:", chan.recv_exit_status())
    
    ssh.close()

if __name__ == '__main__':
    remove_remaining()