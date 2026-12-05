#!/usr/bin/env python3
import paramiko, os, sys

DEVICE = '192.168.68.51'
USER = 'mobile'
PASS = 'alpine'

DEB_LOCAL = r'C:\Users\Xx420\newstage\packages\latest_build.deb'
DEB_REMOTE = '/var/mobile/com.recreated.dynamicstage.deb'

def deploy():
    ssh = paramiko.SSHClient()
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    print(f"Connecting to {DEVICE} as {USER}...")
    ssh.connect(DEVICE, username=USER, password=PASS, timeout=15, banner_timeout=15)
    print("Connected!")
    
    sftp = ssh.open_sftp()
    print(f"Uploading {DEB_LOCAL} to {DEB_REMOTE}...")
    sftp.put(DEB_LOCAL, DEB_REMOTE)
    sftp.close()
    print("Upload complete!")
    
    print("Installing package...")
    chan = ssh.get_transport().open_session()
    chan.exec_command(f'sudo -S -p "" dpkg -i {DEB_REMOTE}')
    chan.send(PASS + '\n')
    chan.shutdown_write()
    stdout = chan.makefile('r', -1).read()
    stderr = chan.makefile_stderr('r', -1).read()
    status = chan.recv_exit_status()
    chan.close()
    print(f"dpkg exit status: {status}")
    print(f"STDOUT: {stdout}")
    print(f"STDERR: {stderr}")
    
    if status == 0:
        print("Package installed successfully!")
        print("Respringing...")
        chan = ssh.get_transport().open_session()
        chan.exec_command("sudo -S -p '' killall SpringBoard")
        chan.send(PASS + '\n')
        chan.shutdown_write()
        status = chan.recv_exit_status()
        chan.close()
        print(f"Respring exit status: {status}")
    else:
        print("Package installation failed!")
    
    ssh.close()
    return status == 0

if __name__ == '__main__':
    success = deploy()
    sys.exit(0 if success else 1)