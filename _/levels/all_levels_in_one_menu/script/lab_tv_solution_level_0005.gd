class_name LabTvSolutionLevel0005
extends LabTvSolutionAbstractSubmitNode


@export var _sender: LabTvSendBytesToUdpTarget
@export var _time_between_step: float = 1.0

func await_a_bit() -> void:
	await get_tree().create_timer(_time_between_step).timeout

const USHORT_MAX : float = 65535.0
func submit_solution() -> void:
	var pack_of_three_byte := PackedByteArray()
	var short_x: int = 16448
	var short_y: int= 60909
	var byte_x: int = (float(short_x) / float(USHORT_MAX))*255.0  #shortx to sbyte x
	var byte_y: int = (float(short_y) / float(USHORT_MAX))*255.0 #shorty to sbyte y
	print("byte_x: ", byte_x, " byte_y: ", byte_y)
	pack_of_three_byte.append(byte_x)
	pack_of_three_byte.append(byte_y)
	_sender.send_bytes_to_target(pack_of_three_byte)

	
func signed_byte_to_unsigned(value: int) -> int:
	return value+127
