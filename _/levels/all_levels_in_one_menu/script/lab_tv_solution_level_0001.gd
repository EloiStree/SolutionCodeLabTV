## Solution is to blink 3 time in less that one seconds with a byte of 0000000 and 000001
class_name LabTvSolutionLevel0001
extends LabTvSolutionAbstractSubmitNode

@export var _sender: LabTvSendBytesToUdpTarget

func submit_solution() -> void:
	print("Submitting solution for LabTvSolutionLevel0001")
	await get_tree().create_timer(0.1).timeout
	_sender.send_bytes_to_target(PackedByteArray([0b00000000]))
	await get_tree().create_timer(0.1).timeout
	_sender.send_bytes_to_target(PackedByteArray([0b000001]))
	await get_tree().create_timer(0.1).timeout
	_sender.send_bytes_to_target(PackedByteArray([0b00000000]))
	await get_tree().create_timer(0.1).timeout
	_sender.send_bytes_to_target(PackedByteArray([0b000001]))
	await get_tree().create_timer(0.1).timeout
	_sender.send_bytes_to_target(PackedByteArray([0b00000000]))
	await get_tree().create_timer(0.1).timeout
	_sender.send_bytes_to_target(PackedByteArray([0b000001]))
