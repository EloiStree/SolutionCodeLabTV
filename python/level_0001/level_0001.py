import socket
import sys
import time

target_ip = "192.168.178.66"
true_byte = b'\x01'
false_byte = b'\x00'
not_byte = b''
too_much_byte = b'\xfffff'

socket_sender = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)

socket_sender.sendto(not_byte, (target_ip, 2501))
time.sleep(1)
socket_sender.sendto(too_much_byte, (target_ip, 2501))
time.sleep(1)

## For funcan
for i in range(10):
    socket_sender.sendto(true_byte, (target_ip, 2501))
    time.sleep(1)
    socket_sender.sendto(false_byte, (target_ip, 2501))
    time.sleep(1)

## Solution
for i in range(3):
    socket_sender.sendto(true_byte, (target_ip, 2501))
    time.sleep(0.2)
    socket_sender.sendto(false_byte, (target_ip, 2501))
    time.sleep(0.2)



