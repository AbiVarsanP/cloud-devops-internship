from http.server import BaseHTTPRequestHandler, HTTPServer
import socket
import os

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        message = os.getenv("APP_MESSAGE", "Hello from Kubernetes!")
        response = f"{message} Running on {socket.gethostname()}"

        self.send_response(200)
        self.send_header("Content-type", "text/plain")
        self.end_headers()
        self.wfile.write(response.encode())

port = int(os.getenv("APP_PORT", "5000"))

server = HTTPServer(("0.0.0.0", port), Handler)
print(f"Application running on port {port}", flush=True)
server.serve_forever()