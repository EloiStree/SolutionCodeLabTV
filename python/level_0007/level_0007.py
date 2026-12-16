import socket
import random
import struct
import time

target_ip = "192.168.178.66"
port = 2501
socket_sender = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)

binary_image:str = """
11111111
11111111
11000011
11000011
11000011
11000011
11111111
11111111
"""

## Solution ulong: 18446677844303282175, long: -66229406269441


def binary_image_to_bytes(binary_image: str) -> bytes:
    # remove anything that is not 0 or 1
    binary_image = "".join(filter(lambda c: c in "01", binary_image))
    result = bytearray()
    for i in range(0, len(binary_image), 8):
        byte = int(binary_image[i:i+8], 2)
        result.append(byte)
    return bytes(result)


# while True:
# 	long_value = random.randrange(-9223372036854775808, 9223372036854775807)
# 	long_value_as_little_endian_struct = struct.pack('<q', long_value)
# 	socket_sender.sendto(long_value_as_little_endian_struct, (target_ip, port))
# 	print(str(long_value))
# 	time.sleep(1)

while True:
    image_bytes = binary_image_to_bytes(binary_image)
    # print bytes as ulong and long value
    for i in range(0, len(image_bytes), 8):
        chunk = image_bytes[i:i+8]
        if len(chunk) < 8:
            chunk = chunk.ljust(8, b'\x00')
        ulong_value = struct.unpack('<Q', chunk)[0]
        long_value = struct.unpack('<q', chunk)[0]
        print(f"ulong: {ulong_value}, long: {long_value}")
    socket_sender.sendto(image_bytes, (target_ip, port))
    time.sleep(1)