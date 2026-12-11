class_name LabTvSolutionLevel0002
extends LabTvSolutionAbstractSubmitNode


@export var _sender: LabTvSendBytesToUdpTarget
@export var _time_to_wait: float = 1.0

func wait(time: float) -> void:
	await get_tree().create_timer(time).timeout

func wait_a_bit() -> void:
	await wait(_time_to_wait)



func submit_solution() -> void:
	print("Submitting solution for LabTvSolutionLevel0002")
	# await wait_a_bit()
	# _sender.send_bytes_to_target(PackedByteArray([0b00000000]))
	# await wait_a_bit()
	# _sender.send_bytes_to_target(PackedByteArray([0b10000000]))
	# await wait_a_bit()
	# _sender.send_bytes_to_target(PackedByteArray([0b01000000]))
	# await wait_a_bit()
	# _sender.send_bytes_to_target(PackedByteArray([0b00100000]))
	# await wait_a_bit()
	# _sender.send_bytes_to_target(PackedByteArray([0b00010000]))
	# await wait_a_bit()
	# _sender.send_bytes_to_target(PackedByteArray([0b00001000]))
	# await wait_a_bit()
	# _sender.send_bytes_to_target(PackedByteArray([0b00000100]))
	# await wait_a_bit()
	# _sender.send_bytes_to_target(PackedByteArray([0b00000010]))
	# await wait_a_bit()
	# _sender.send_bytes_to_target(PackedByteArray([0b00000001]))

	await wait_a_bit() # .
	_sender.send_bytes_to_target(PackedByteArray([0b00000001]))
	await wait_a_bit() # -
	_sender.send_bytes_to_target(PackedByteArray([0b00000010])) 
	await wait_a_bit() # 0
	_sender.send_bytes_to_target(PackedByteArray([0b11111100]))
	await wait_a_bit() # 1
	_sender.send_bytes_to_target(PackedByteArray([0b01100000]))
	await wait_a_bit() # 2
	_sender.send_bytes_to_target(PackedByteArray([0b11011010]))
	await wait_a_bit() # 3
	_sender.send_bytes_to_target(PackedByteArray([0b11110010]))
	await wait_a_bit() # 4
	_sender.send_bytes_to_target(PackedByteArray([0b01100110]))
	await wait_a_bit() # 5
	_sender.send_bytes_to_target(PackedByteArray([0b10110110]))
	await wait_a_bit() # 6
	_sender.send_bytes_to_target(PackedByteArray([0b10111110]))
	await wait_a_bit() # 7
	_sender.send_bytes_to_target(PackedByteArray([0b11100000]))
	await wait_a_bit() # 8
	_sender.send_bytes_to_target(PackedByteArray([0b11111110]))
	await wait_a_bit() # 9
	_sender.send_bytes_to_target(PackedByteArray([0b11110110]))
	await wait_a_bit() # 10
	
