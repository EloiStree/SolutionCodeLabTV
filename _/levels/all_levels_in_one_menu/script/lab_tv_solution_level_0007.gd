class_name LabTvSolutionLevel0007
extends LabTvSolutionAbstractSubmitNode


@export var _sender: LabTvSendBytesToUdpTarget
@export var _time_between_step: float = 1.0

@export_multiline var _text_image_solution: String="""
11111111
11111111
11000011
11000011
11000011
11000011
11111111
11111111
"""

@export_multiline var _text_image_off: String="""
00000000
00000000
00000000
00000000
00000000
00000000
00000000
00000000
"""

@export_multiline var _text_image_on: String="""
11111111
11111111
11111111
11111111
11111111
11111111
11111111
11111111
"""

func await_a_bit() -> void:
	await get_tree().create_timer(_time_between_step).timeout

func await_for_seconds(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout

func submit_solution() -> void:
	for i in range(5):
		await await_for_seconds(0.1)
		send_text_image(_text_image_on)
		await await_for_seconds(0.1)
		send_text_image(_text_image_off)

	var solution_lines := _text_image_solution.strip_edges(true).split("\n")
	var count_down:float =0.25
	while count_down > 0.0:
		var what_to_send: String = ""
		for j in range(solution_lines.size()):
			what_to_send = ""
			for i in range(8):
				if i==j:
					what_to_send += solution_lines[i]
				else:
					what_to_send += "00000000"
			send_text_image(what_to_send)
			await await_for_seconds(count_down)
		count_down -= 0.05

	for x in range(300):
		var what_to_send: String = ""
		for j in range(solution_lines.size()):
			what_to_send = ""
			for i in range(8):
				if i==j:
					what_to_send += solution_lines[i]
				else:
					what_to_send += "00000000"
			send_text_image(what_to_send)
			await await_for_seconds(0.01)

	await await_a_bit()
	send_text_image(_text_image_solution)


func send_text_image(text_image: String) -> void:
	# Convert the text image to bytes and send it using the sender
	var bytes := PackedByteArray()
	for line in text_image.strip_edges(true).split("\n"):
		var packed_byte := 0
		var bit_count := 0
		for pixel in line:
			if pixel != "0" and pixel != "1":
				continue
			packed_byte = (packed_byte << 1) | (1 if pixel == "1" else 0)
			bit_count += 1
			if bit_count == 8:
				bytes.append(packed_byte)
				packed_byte = 0
				bit_count = 0
		if bit_count > 0:
			bytes.append(packed_byte << (8 - bit_count))
	_sender.send_bytes_to_target(bytes)
	#print("Sent bytes length: ", bytes.size(), " text image: ", text_image)
