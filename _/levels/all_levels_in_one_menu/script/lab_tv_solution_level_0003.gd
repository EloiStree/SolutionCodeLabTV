

class_name LabTvSolutionLevel0003
extends LabTvSolutionAbstractSubmitNode


@export var _sender: LabTvSendBytesToUdpTarget
@export var _time_to_wait: float = 0.2

func wait(time: float) -> void:
	await get_tree().create_timer(time).timeout

func wait_a_bit() -> void:
	await wait(_time_to_wait)

func turn_char_to_packed_byte_array(letter: String) -> PackedByteArray:
	return letter.to_utf8_buffer()

func submit_solution() -> void:
	print("Submitting solution for LabTvSolutionLevel0003")
	await wait_a_bit()
	_sender.send_bytes_to_target(turn_char_to_packed_byte_array("0"))
	await wait_a_bit()
	_sender.send_bytes_to_target(turn_char_to_packed_byte_array("R"))
	await wait_a_bit()
	_sender.send_bytes_to_target(turn_char_to_packed_byte_array("r"))
	await wait_a_bit()
	_sender.send_bytes_to_target(turn_char_to_packed_byte_array("Y"))
	await wait_a_bit()
	_sender.send_bytes_to_target(turn_char_to_packed_byte_array("y"))
	await wait_a_bit()
	_sender.send_bytes_to_target(turn_char_to_packed_byte_array("G"))
	await wait_a_bit()
	_sender.send_bytes_to_target(turn_char_to_packed_byte_array("g"))
	await wait_a_bit()
	_sender.send_bytes_to_target(turn_char_to_packed_byte_array("Y"))
	await wait_a_bit()
	_sender.send_bytes_to_target(turn_char_to_packed_byte_array("y"))
	await wait_a_bit()
	_sender.send_bytes_to_target(turn_char_to_packed_byte_array("R"))
	await wait_a_bit()
	_sender.send_bytes_to_target(turn_char_to_packed_byte_array("r"))
	await wait_a_bit()
	_sender.send_bytes_to_target(turn_char_to_packed_byte_array("1"))
	await wait_a_bit()
	_sender.send_bytes_to_target(turn_char_to_packed_byte_array("0"))
