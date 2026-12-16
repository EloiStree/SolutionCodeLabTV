import socket
import sys

target_ip = "192.168.178.66"
message = "Hello World".encode("utf-8")

with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
	sock.sendto(message, (target_ip, 2501))
