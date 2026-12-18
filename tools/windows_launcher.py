#!/usr/bin/env python3

from __future__ import annotations

import argparse
import configparser
import os
from pathlib import Path
import re
import shutil
import socket
import subprocess
import sys
import time
import urllib.request
import json

ROOT = Path(__file__).resolve().parent.parent


def find_binary(root=ROOT):
    for rel in ('build-windows/Release/sloppy.exe', 'build-windows/sloppy.exe',
                'build-win/Release/sloppy.exe', 'build-win/sloppy.exe', 'sloppy.exe'):
        path = root / rel
        if path.is_file():
            return path
    raise FileNotFoundError('sloppy.exe not found. Run build-windows.cmd first.')


def read_config(root=ROOT):
    cfg = configparser.ConfigParser(interpolation=None)
    with (root / 'sloppy.cfg').open(encoding='utf-8') as file:
        cfg.read_file(file)
    port = cfg.getint('dispatch', 'bind_port')
    game_port = cfg.getint('game', 'bind_port')
    https_port = cfg.getint('routing', 'https_port', fallback=443)
    hosts = [x.strip() for x in cfg.get('routing', 'hosts', fallback='').split(',') if x.strip()]
    if not all(re.fullmatch(r'[A-Za-z0-9.-]+', h) for h in hosts):
        raise ValueError('Invalid DNS hostname in sloppy.cfg [routing] hosts')
    if any(not 1 <= p <= 65535 for p in (port, game_port, https_port)):
        raise ValueError('Invalid TCP/UDP port in sloppy.cfg')
    return port, game_port, https_port, hosts


def check_port(port, proto='tcp'):
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM if proto == 'udp' else socket.SOCK_STREAM)
    try:
        sock.bind(('127.0.0.1', port))
    except OSError as error:
        raise RuntimeError(f'{proto.upper()} port {port} on 127.0.0.1 is unavailable: {error}') from error
    finally:
        sock.close()


def make_cert(root, hosts):
    openssl = shutil.which('openssl.exe') or shutil.which('openssl')
    if not openssl:
        raise RuntimeError('OpenSSL is required for --routing. Install OpenSSL and add it to PATH.')
    if not hosts:
        raise RuntimeError('No routing hosts configured')
    tls = root / '.local-tls'
    tls.mkdir(exist_ok=True)
    cert, key = tls / 'cert.pem', tls / 'key.pem'
    
    
    extra = ','.join([f'DNS:{host}' for host in hosts] + ['IP:127.0.0.1'])
    cmd = [openssl, 'req', '-x509', '-newkey', 'rsa:2048', '-nodes', '-sha256', '-days', '30',
           '-keyout', str(key), '-out', str(cert), '-subj', '/CN=' + hosts[0],
           '-addext', 'subjectAltName=' + extra]
    subprocess.run(cmd, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)
    return cert, key


def wait_dispatch(port, process, deadline=30):
    address = f'http://127.0.0.1:{port}/query_region_list'
    opener = urllib.request.build_opener(urllib.request.ProxyHandler({}))
    until = time.monotonic() + deadline
    while time.monotonic() < until:
        if process.poll() is not None:
            raise RuntimeError(f'Server exited with code {process.returncode} (see console output)')
        try:
            with opener.open(address, timeout=1) as result:
                payload = json.load(result)
                if payload.get('retcode') == 0:
                    return
        except (OSError, ValueError, KeyError):
            pass
        time.sleep(.2)
    raise RuntimeError(f'Dispatch 127.0.0.1:{port} did not respond')


def windows_hosts(action, root=ROOT):
    script = root / 'tools' / 'windows_hosts.ps1'
    result = subprocess.run(['powershell.exe', '-NoProfile', '-ExecutionPolicy', 'Bypass',
                             '-File', str(script), '-Action', action])
    if result.returncode:
        raise RuntimeError(f'Windows hosts {action} failed (UAC denied or script error).')


def run(argv=None):
    parser = argparse.ArgumentParser(description='Sloppy native Windows launcher')
    parser.add_argument('--routing', action='store_true', help='Run local HTTPS/HTTP SDK proxy')
    parser.add_argument('--manage-hosts', action='store_true',
                        help='With --routing: UAC-approved temporary hosts mapping, reverted at exit')
    args = parser.parse_args(argv)
    if args.manage_hosts and not args.routing:
        parser.error('--manage-hosts requires --routing')
    if sys.platform != 'win32':
        raise RuntimeError('This launcher is for native Windows. On Linux use start-linux.sh.')
    binary = find_binary()
    port, game_port, https_port, hosts = read_config()
    check_port(port)
    check_port(game_port, 'udp')
    if args.routing:
        check_port(https_port)
        if 80 != https_port:
            try: check_port(80)
            except RuntimeError: print('[WARN] Port 80 is busy; only HTTPS proxy may work.',flush=True)
        cert, key = make_cert(ROOT, hosts)
    children = []
    installed_hosts = False
    try:
        if args.routing and args.manage_hosts:
            windows_hosts('Install')
            installed_hosts = True
        if args.routing and not args.manage_hosts:
            missing = [host for host in hosts if '127.0.0.1' not in {
                record[4][0] for record in socket.getaddrinfo(host, None, family=socket.AF_INET)}]
            if missing:
                raise RuntimeError('Routing hosts do not point to 127.0.0.1: '+', '.join(missing) +
                                   '\nRun tools\\windows_hosts.ps1 -Action Install as Administrator, '
                                   'or use --manage-hosts.')
        print(f'[SERVER] {binary} (TCP {port} / UDP {game_port})',flush=True)
        server = subprocess.Popen([str(binary)], cwd=ROOT)
        children.append(server)
        wait_dispatch(port, server)
        print('[OK] Local CBT1 dispatch is responding',flush=True)
        if args.routing:
            proxy_cmd = [sys.executable, '-u', str(ROOT/'tools/https_proxy.py'),
                         '--port', str(https_port), '--http-port', '80',
                         '--upstream', f'http://127.0.0.1:{port}',
                         '--cert', str(cert), '--key', str(key)]
            proxy = subprocess.Popen(proxy_cmd, cwd=ROOT)
            children.append(proxy)
            time.sleep(1)
            if proxy.poll() is not None:
                raise RuntimeError('HTTPS proxy terminated; check port 443 and certificate')
            print('[OK] Local HTTPS proxy running. Client compatibility/TLS still needs in-game verification.',flush=True)
            print('[SECURITY] No certificates were automatically trusted by Windows.',flush=True)
        print('[READY] Sloppy Lite: http://127.0.0.1:'+str(port)+'/ (Ctrl+C to stop)',flush=True)
        while server.poll() is None and all(p.poll() is None for p in children):
            time.sleep(.3)
        return server.returncode if server.returncode is not None else 1
    except KeyboardInterrupt:
        print('\n[STOP] Shutting down Sloppy...',flush=True)
        return 0
    finally:
        for process in reversed(children):
            if process.poll() is None:
                process.terminate()
        for process in reversed(children):
            try:
                process.wait(timeout=5)
            except subprocess.TimeoutExpired:
                process.kill()
        if installed_hosts:
            try: windows_hosts('Remove')
            except (OSError, RuntimeError) as error:
                print(f'[WARNING] Could not restore hosts: {error}\n'
                      'Run powershell.exe -File tools\\windows_hosts.ps1 -Action Remove',flush=True)


if __name__ == '__main__':
    try:
        sys.exit(run())
    except (OSError, ValueError, RuntimeError, subprocess.CalledProcessError) as error:
        print('[ERROR]',error,flush=True)
        sys.exit(1)
