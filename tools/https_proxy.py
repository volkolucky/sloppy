#!/usr/bin/env python3

import argparse, ssl, http.server, urllib.request, urllib.error, os, sys, threading
class H(http.server.BaseHTTPRequestHandler):
    server_version='CBT1LocalProxy/1.0'
    def handle_any(self):
        path=self.path
        if not path.startswith('/') or path.startswith('//'):
            self.send_error(400);return
        n=int(self.headers.get('Content-Length') or 0)
        if n>5*1024*1024: self.send_error(413);return
        body=self.rfile.read(n) if n else None
        safe_path=path.split('?',1)[0]
        dest=self.server.upstream + path
        headers={}
        if self.headers.get('Content-Type'): headers['Content-Type']=self.headers['Content-Type']
        req=urllib.request.Request(dest, data=body if self.command in ('POST','PUT','PATCH') else None, method=self.command, headers=headers)
        try:
            with urllib.request.build_opener(urllib.request.ProxyHandler({})).open(req, timeout=8) as resp:
                code=resp.status; data=resp.read(); content_type=resp.headers.get('Content-Type','application/json')
        except urllib.error.HTTPError as e:
            code=e.code; data=e.read(); content_type=e.headers.get('Content-Type','text/plain')
        except Exception as e:
            print('[HTTPS] upstream connection failed:',str(e),flush=True)
            self.send_error(502);return
        
        host=self.headers.get('Host','-')
        print(f'[HTTP] {self.command} {safe_path} host={host} -> {code}',flush=True)
        self.send_response(code)
        self.send_header('Content-Type',content_type)
        self.send_header('Content-Length',str(len(data)))
        self.end_headers()
        try:self.wfile.write(data)
        except OSError:pass
    do_GET=do_POST=do_PUT=do_PATCH=handle_any
    def log_message(self, fmt, *args): pass
class S(http.server.ThreadingHTTPServer):
    daemon_threads=True
    allow_reuse_address=True
    def get_request(self):
        while True:
            s,a=self.socket.accept()
            try:
                s=self.context.wrap_socket(s,server_side=True)
            except ssl.SSLError as e:
                print('[HTTPS] TLS handshake error:',str(e), flush=True)
                s.close();continue
            return s,a

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--port',type=int,default=443)
    ap.add_argument('--upstream',required=True)
    ap.add_argument('--http-port',type=int,default=80)
    ap.add_argument('--cert',required=True)
    ap.add_argument('--key',required=True)
    ap.add_argument('--drop-uid',type=int)
    ap.add_argument('--drop-gid',type=int)
    args=ap.parse_args()
    ctx=ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
    
    try:
        ctx.minimum_version=ssl.TLSVersion.TLSv1
        ctx.set_ciphers('ALL:@SECLEVEL=0')
    except ssl.SSLError as e: print('[HTTPS] TLS compatibility warning:',e,flush=True)
    ctx.load_cert_chain(args.cert,args.key)
    def report_sni(sock, name, context):
        
        
        print('[TLS] incoming handshake; SNI='+(name or '(absent)'),flush=True)
    ctx.set_servername_callback(report_sni)
    server=S(('127.0.0.1',args.port),H)
    server.context=ctx
    server.upstream=args.upstream
    http_server=None
    try:
        http_server=http.server.ThreadingHTTPServer(('127.0.0.1',args.http_port),H)
        http_server.daemon_threads=True
        http_server.upstream=args.upstream
        print(f'[HTTP]  listening 127.0.0.1:{args.http_port}; forwarding to {args.upstream}',flush=True)
    except OSError as e: print('[HTTP] Port 80 not available:',str(e),flush=True)
    if hasattr(os, 'geteuid') and os.geteuid()==0 and args.drop_uid is not None:
        if args.drop_gid is not None: os.setgroups([]); os.setgid(args.drop_gid)
        os.setuid(args.drop_uid)
    if http_server: threading.Thread(target=http_server.serve_forever,daemon=True).start()
    print(f'[HTTPS] listening 127.0.0.1:{args.port}; forwarding to {args.upstream}',flush=True)
    server.serve_forever(poll_interval=.2)
if __name__=='__main__':main()
