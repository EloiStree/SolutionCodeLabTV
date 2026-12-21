class_name LabTvSolutionLevel0006
extends LabTvSolutionAbstractSubmitNode


@export var _sender: LabTvSendBytesToUdpTarget
@export var _time_between_step: float = 1.0
@export var _integer_to_send: int = 2147483646

func await_a_bit() -> void:
	await get_tree().create_timer(_time_between_step).timeout

const USHORT_MAX : float = 65535.0
func submit_solution() -> void:
	var pack_of_three_byte := PackedByteArray()

	var integer_as_bytes := PackedByteArray()
	integer_as_bytes.append(_integer_to_send & 0xFF)
	integer_as_bytes.append((_integer_to_send >> 8) & 0xFF)
	integer_as_bytes.append((_integer_to_send >> 16) & 0xFF)
	integer_as_bytes.append((_integer_to_send >> 24) & 0xFF)
	pack_of_three_byte = integer_as_bytes
	_sender.send_bytes_to_target(pack_of_three_byte)

	
func signed_byte_to_unsigned(value: int) -> int:
	return value+127
