class_name LabTvSolutionLevel0008
extends LabTvSolutionAbstractSubmitNode


@export var _sender: LabTvSendBytesToUdpTarget
@export var _time_between_step: float = 1.0

func await_a_bit() -> void:
	await get_tree().create_timer(_time_between_step).timeout

func await_for_seconds(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout

func build_four_float_array(a: float, b: float, c: float, d: float) -> PackedByteArray:
	var bytes := PackedByteArray()
	for value in [a, b, c, d]:
		var packed := PackedByteArray()
		packed.resize(4)
		packed.encode_float(0, value)
		for i in range(4):
			bytes.append(packed[i])
	return bytes

func push_four_floats(a: float, b: float, c: float, d: float) -> void:
	var bytes := build_four_float_array(a, b, c, d)
	_sender.send_bytes_to_target(bytes)

func submit_solution() -> void:
	push_four_floats(-0.00001234567890123456789,-1,0.5,1)
	await await_a_bit()
	push_four_floats(-1,0,0,0)
	await await_a_bit()
	push_four_floats(1,0,0,0)
	await await_a_bit()
	push_four_floats(0,-1,0,0)
	await await_a_bit()
	push_four_floats(0,1,0,0)
	await await_a_bit()
	push_four_floats(1,1,1,1)
	await await_a_bit()
	push_four_floats(-1,-1,-1,-1)
	await await_a_bit()
	push_four_floats(-0.5,-0.5,0.5,0.5)
