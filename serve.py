# -*- coding: utf-8 -*-
"""Quick local server for Father's Day page."""
import http.server
import socketserver
import os
import socket

port = 8080
os.chdir(r"D:\FatherDay")

# Check if port is available
sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
result = sock.connect_ex(('127.0.0.1', port))
sock.close()

if result == 0:
    print(f"Port {port} is in use, trying {port+1}...")
    port = port + 1

handler = http.server.SimpleHTTPRequestHandler

with socketserver.TCPServer(("0.0.0.0", port), handler) as httpd:
    # Get local IP
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.connect(("8.8.8.8", 80))
    local_ip = s.getsockname()[0]
    s.close()

    print("=" * 50)
    print("  Father's Day page is running!")
    print("=" * 50)
    print(f"\n  Local access: http://127.0.0.1:{port}")
    print(f"  LAN access:   http://{local_ip}:{port}")
    print(f"\n  Share the LAN link with family on the same WiFi!")
    print(f"\n  Press Ctrl+C to stop")
    print()
    httpd.serve_forever()
