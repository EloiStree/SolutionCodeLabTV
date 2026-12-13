class_name LabTvSolutionLevel0004
extends LabTvSolutionAbstractSubmitNode


@export var _sender: LabTvSendBytesToUdpTarget
@export var _time_between_step: float = 1.0

func await_a_bit() -> void:
	await get_tree().create_timer(_time_between_step).timeout

func submit_solution() -> void:
	var pack_of_three_byte := PackedByteArray()
	pack_of_three_byte.append(signed_byte_to_unsigned(0))
	pack_of_three_byte.append(signed_byte_to_unsigned(0))
	pack_of_three_byte.append(signed_byte_to_unsigned(0))
	_sender.send_bytes_to_target(pack_of_three_byte)

	await await_a_bit()
	_sender.send_a_byte_to_target(signed_byte_to_unsigned(-127))
	await await_a_bit()
	_sender.send_a_byte_to_target(signed_byte_to_unsigned(0))
	await await_a_bit()
	_sender.send_a_byte_to_target(signed_byte_to_unsigned(127))

	pack_of_three_byte.clear()
	pack_of_three_byte.append(signed_byte_to_unsigned(-127))
	pack_of_three_byte.append(signed_byte_to_unsigned(-127))
	pack_of_three_byte.append(signed_byte_to_unsigned(-127))
	_sender.send_bytes_to_target(pack_of_three_byte)

	await await_a_bit()
	
	pack_of_three_byte.clear()
	pack_of_three_byte.append(signed_byte_to_unsigned(40))
	pack_of_three_byte.append(signed_byte_to_unsigned(49))
	pack_of_three_byte.append(signed_byte_to_unsigned(82))
	_sender.send_bytes_to_target(pack_of_three_byte)
	
func signed_byte_to_unsigned(value: int) -> int:
	return value+127
