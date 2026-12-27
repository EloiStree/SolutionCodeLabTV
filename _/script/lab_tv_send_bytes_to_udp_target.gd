
class_name LabTvSendBytesToUdpTarget
extends Node

@export var _target_ipv4: String = "127.0.0.1"
@export var _target_port: int = 2501

var _udp := PacketPeerUDP.new()


func _ready() -> void:
	set_target_and_port()


func set_target_ipv4(ipv4: String) -> void:
	_target_ipv4 = ipv4
	set_target_and_port()

func set_target_port_from_string(port:String):
	if port.is_valid_int():
		set_target_port(int(port))

func set_target_port(port: int) -> void:
	_target_port = port
	set_target_and_port()


func set_target_and_port(ipv4: String = "", port: int = -1) -> void:
	if not ipv4.is_empty():
		_target_ipv4 = ipv4

	if port >= 0:
		_target_port = port

	var error := _udp.set_dest_address(_target_ipv4, _target_port)

	if error != OK:
		push_error(
			"Failed to configure UDP target %s:%d : %s"
			% [_target_ipv4, _target_port, error_string(error)]
		)

func send_a_integer_as_one_unsigned_byte(value:int):
	var byte:PackedByteArray= PackedByteArray()
	byte.append(value)
	send_bytes_to_target(byte)

func send_a_byte_as_true():
	send_a_byte_to_target(1)
func send_a_byte_as_false():
	send_a_byte_to_target(0)
	
func send_a_four_byte_float_32(value: float) -> void:
	var pack := PackedByteArray()
	pack.resize(4)
	pack.encode_float(0, value)
	send_bytes_to_target(pack)
	
func send_a_four_byte_signed_integer_32(value: int) -> void:
	var pack := PackedByteArray()
	pack.resize(4)
	pack.encode_s32(0, value)
	send_bytes_to_target(pack)

func send_a_four_byte_unsigned_integer_32(value: int) -> void:
	var pack := PackedByteArray()
	pack.resize(4)
	pack.encode_u32(0, value)
	send_bytes_to_target(pack)
	
func send_a_eight_byte_signed_integer_64(value: int) -> void:
	var pack := PackedByteArray()
	pack.resize(8)
	pack.encode_s64(0, value)
	send_bytes_to_target(pack)

func send_a_eight_byte_unsigned_integer_64(value: int) -> void:
	var pack := PackedByteArray()
	pack.resize(8)
	pack.encode_u64(0, value)
	send_bytes_to_target(pack)
	

func send_a_byte_as_boolean(value:bool):
	if value:
		send_a_byte_as_true()
	else:
		send_a_byte_as_false()
	
func send_a_byte_to_target(value: int) -> void:
	send_bytes_to_target(PackedByteArray([value & 0xFF]))

func send_bytes_to_target(bytes: PackedByteArray) -> void:
	var error := _udp.put_packet(bytes)

	if error != OK:
		push_error("Failed to send UDP packet: %s" % error_string(error))

func send_text_as_utf8_to_target(text_to_send: String) -> void:
	send_bytes_to_target(text_to_send.to_utf8_buffer())

func send_text_as_utf8_to_target_with_line_return(text_to_send: String) -> void:
	send_text_as_utf8_to_target(text_to_send + "\n")

func _exit_tree() -> void:
	_udp.close()
	
func send_text_image_as_bytes_from_01(text_image_01:String):
	var packed_byte_array := PackedByteArray()
	var text := text_image_01

	var byte_build: int = 0
	var bit_count: int = 0

	for i in range(text.length()):
		var character: String = text.substr(i, 1)
		if character != "0" and character != "1":
			continue

		byte_build = (byte_build << 1) | int(character)
		bit_count += 1

		if bit_count == 8:
			packed_byte_array.append(byte_build)
			byte_build = 0
			bit_count = 0

	if bit_count > 0:
		byte_build = byte_build << (8 - bit_count)
		packed_byte_array.append(byte_build)
	send_bytes_to_target(packed_byte_array)


func send_text_image_as_bytes_from_09(text_image_09: String) -> void:
	var packed_byte_array := PackedByteArray()
	for i in range(text_image_09.length()):
		var c: String = text_image_09.substr(i, 1)
		if c == "0" or c == "1" or\
			c == "2" or c == "3" or\
			c == "4" or c == "5" or\
			c == "6" or c == "7" or\
			c == "8" or c == "9":
			var value := float(c)
			var percent :float = value / 9.0
			packed_byte_array.append(int(percent * 255))
	send_bytes_to_target(packed_byte_array)

func send_text_image_as_bytes_from_rgbycp01(text_image:String):
	var packed_byte_array := PackedByteArray()
	for i in range(text_image.length()):
		var c: String = text_image.to_lower().substr(i, 1)
		match c:
			"r":
				packed_byte_array.append_array([255,0,0])
			"g":
				packed_byte_array.append_array([0,255,0])
			"b":
				packed_byte_array.append_array([0,0,255])
			"y":
				packed_byte_array.append_array([255,255,0])
			"c":
				packed_byte_array.append_array([0,255,255])
			"p":
				packed_byte_array.append_array([255,0,255])	
			"0":
				packed_byte_array.append_array([0,0,0])
			"1":
				packed_byte_array.append_array([255,255,255])
			"2":
				packed_byte_array.append_array([31,31,31])
			"3":
				packed_byte_array.append_array([62,62,62])
			"4":
				packed_byte_array.append_array([93,93,93])
			"5":
				packed_byte_array.append_array([127,127,127])
			"6":
				packed_byte_array.append_array([170,170,170])
			"7":
				packed_byte_array.append_array([198,198,198])
			"8":
				packed_byte_array.append_array([226,226,226])
			"9":
				packed_byte_array.append_array([255,255,255])
			"?":
				packed_byte_array.append_array([randi() % 256, randi() % 256, randi() % 256])
			_:
				continue
	print("RGB SIZE",packed_byte_array.size())
	send_bytes_to_target(packed_byte_array)



func send_empty_array_of_size(size: int):
	var packed_byte_array := PackedByteArray()
	for i in range(size):
		packed_byte_array.append(0)
	send_bytes_to_target(packed_byte_array)

func send_cheat_code_load_guid_level(guid:String):
	var packed_byte_array := PackedByteArray()
	for i in range(guid.length()):
		packed_byte_array.append(int(guid[i]))
	send_bytes_to_target(packed_byte_array)

func send_cheat_code_next_level():
	send_empty_array_of_size(12345)

func send_cheat_code_previous_level():
	send_empty_array_of_size(12344)
