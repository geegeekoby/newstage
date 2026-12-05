#!/usr/bin/env python3
import subprocess, os, sys, paramiko, glob

DEVICE = '172.20.10.11'
USER = 'mobile'
PASS = 'alpine'

def wsl_run(cmd):
    full = f'cd /mnt/c/Users/Xx420/newstage && export THEOS=/opt/theos && export PATH="/opt/theos/bin:$PATH" && {cmd}'
    result = subprocess.run(['wsl', '--exec', 'bash', '-c', full], capture_output=True, text=True, timeout=600)
    return result.returncode == 0, result.stdout, result.stderr

def build():
    ok, stdout, stderr = wsl_run('make package')
    return 'verify: 3 binaries' in stdout, stdout, stderr

def deploy(ver):
    pattern = f'C:\\\\Users\\\\Xx420\\\\newstage\\\\packages\\\\com.recreated.dynamicstage_4.5.{ver}*.deb'
    files = glob.glob(pattern)
    if not files:
        print('No deb file found')
        return False
    deb = max(files, key=os.path.getmtime)
    remote = f'/var/mobile/Documents/com.recreated.dynamicstage_4.5.{ver}.deb'
    ssh = paramiko.SSHClient()
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    ssh.connect(DEVICE, username=USER, password=PASS, timeout=10)
    sftp = ssh.open_sftp()
    sftp.put(deb, remote)
    sftp.close()
    chan = ssh.get_transport().open_session()
    chan.exec_command(f'sudo -S -p \'\' dpkg -i {remote}')
    chan.send(PASS + '\n')
    chan.shutdown_write()
    status = chan.recv_exit_status()
    ssh.close()
    return status == 0

def respring():
    ssh = paramiko.SSHClient()
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    ssh.connect(DEVICE, username=USER, password=PASS, timeout=10)
    chan = ssh.get_transport().open_session()
    chan.exec_command("sudo -S -p '' killall SpringBoard")
    chan.send(PASS + '\n')
    chan.shutdown_write()
    status = chan.recv_exit_status()
    ssh.close()
    return status == 0

def verify():
    ssh = paramiko.SSHClient()
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    ssh.connect(DEVICE, username=USER, password=PASS, timeout=15)
    def run_cmd(cmd):
        sudo_cmd = f'sudo -S -p \'\' {cmd}'
        chan = ssh.get_transport().open_session()
        chan.exec_command(sudo_cmd)
        chan.send(PASS + '\n')
        chan.shutdown_write()
        out = chan.makefile('r', -1).read()
        chan.makefile_stderr('r', -1).read()
        status = chan.recv_exit_status()
        chan.close()
        return out, status
    stdin, stdout, stderr = ssh.exec_command('ps aux | grep -c \'[S]pringBoard\'')
    count = int(stdout.read().decode().strip().splitlines()[-1])
    if count != 1:
        ssh.close(); return False
    out, _ = run_cmd('ls /var/mobile/.dynamicstage-* 2>/dev/null | grep -E \'launchguard|paneguard\'; ls /var/jb/var/mobile/.dynamicstage-* 2>/dev/null | grep -E \'launchguard|paneguard\'; true')
    if out.strip():
        ssh.close(); return False
    ssh.close()
    return True

if __name__ == '__main__':
    if len(sys.argv) < 2:
        print('Usage: deploy_wireless.py <version>')
        sys.exit(1)
    ver = sys.argv[1]
    print(f'Building version 4.5.{ver}...')
    ok, stdout, stderr = build()
    if not ok:
        print('BUILD FAILED')
        print(stdout[-3000:])
        print(stderr[-3000:])
        sys.exit(1)
    print('Deploying...')
    if not deploy(ver):
        print('DEPLOY FAILED')
        sys.exit(1)
    print('Respringing...')
    if not respring():
        print('RESPRING FAILED')
        sys.exit(1)
    import time
    time.sleep(5)
    print('Verifying...')
    if not verify():
        print('VERIFICATION FAILED')
        sys.exit(1)
    print(f'Version 4.5.{ver} verified on device')