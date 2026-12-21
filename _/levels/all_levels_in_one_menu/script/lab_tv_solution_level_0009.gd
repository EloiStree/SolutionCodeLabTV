class_name LabTvSolutionLevel0009
extends LabTvSolutionAbstractSubmitNode

@export var _sender: LabTvSendBytesToUdpTarget
@export var _time_between_step: float = 1.0

func await_a_bit() -> void:
	await get_tree().create_timer(_time_between_step).timeout

func await_for_seconds(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout

func build_two_float_array(a: float, b: float) -> PackedByteArray:
	var bytes := PackedByteArray()
	for value in [a, b]:
		var packed := PackedByteArray()
		packed.resize(4)
		packed.encode_float(0, value)
		for i in range(4):
			bytes.append(packed[i])
	return bytes

func push_two_floats(a: float, b: float) -> void:
	var bytes := build_two_float_array(a, b)
	_sender.send_bytes_to_target(bytes)

func submit_solution() -> void:
	push_two_floats(1,1)
	await await_a_bit()
	push_two_floats(-1,-1)
	await await_a_bit()
	push_two_floats(0,1)
	await await_a_bit()
	push_two_floats(1,0)
	await await_a_bit()
	push_two_floats(1,-1)
	await await_a_bit()
	push_two_floats(-1,1)
	await await_a_bit()
	push_two_floats(0,0)
