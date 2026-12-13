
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
