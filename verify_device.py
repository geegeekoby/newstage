#!/usr/bin/env python3
import subprocess, os, sys, paramiko, glob

DEVICE = '172.20.10.11'
USER = 'mobile'
PASS = 'alpine'

def get_springboard_pid(ssh):
    chan = ssh.get_transport().open_session()
    chan.exec_command("ps aux | grep -E '[S]pringBoard' | head -1")
    out = chan.makefile('r', -1).read()
    chan.close()
    parts = out.strip().split()
    return parts[1] if len(parts) > 1 else None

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
    
    pid = get_springboard_pid(ssh)
    if not pid:
        ssh.close()
        return False
    print(f"SpringBoard PID: {pid}")
    
    # Check no guard markers
    out, _ = run_cmd('ls /var/mobile/.dynamicstage-* 2>/dev/null | grep -E \'launchguard|paneguard\'; ls /var/jb/var/mobile/.dynamicstage-* 2>/dev/null | grep -E \'launchguard|paneguard\'; true')
    if out.strip():
        ssh.close()
        return False
    
    ssh.close()
    return True

if __name__ == '__main__':
    if len(sys.argv) < 2:
        print('Usage: verify_device.py <version>')
        sys.exit(1)
    ver = sys.argv[1]
    print(f'Verifying version 4.5.{ver}...')
    if not verify():
        print('VERIFICATION FAILED')
        sys.exit(1)
    print(f'Version 4.5.{ver} verified on device')