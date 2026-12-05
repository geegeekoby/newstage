#!/usr/bin/env python3
import paramiko, os

DEVICE = '192.168.68.51'
USER = 'mobile'
PASS = 'alpine'

def download_deb():
    ssh = paramiko.SSHClient()
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    ssh.connect(DEVICE, username=USER, password=PASS, timeout=15)
    sftp = ssh.open_sftp()
    # The installed deb is typically in /var/mobile/com.recreated.dynamicstage.deb if we put it there
    # Let's find where the dylib is
    sftp.get('/var/jb/Library/MobileSubstrate/DynamicLibraries/DynamicStage.dylib', 'C:\\Users\\Xx420\\newstage\\reconstruction\\DynamicStage.dylib')
    sftp.close()
    ssh.close()
    print("Downloaded dylib")

if __name__ == '__main__':
    download_deb()