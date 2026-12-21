
class_name LabTvTextToPackedByteArrayLeftRight
extends Node

signal on_parsed_text_to_packed_byte_array(
	packed_byte_array: PackedByteArray
)

@export var _text_edit: Array[TextEdit]
@export var _button_submit: Button

@export var _size_to_reach:int =0

func _ready() -> void:
	if _button_submit != null:
		_button_submit.pressed.connect(
			push_in_text_to_parse_pointed_by_inspector
		)


func push_in_text_to_parse_pointed_by_inspector() -> void:
	for text_edit in _text_edit:
		if text_edit != null:
			push_in_text_to_parse(text_edit.text)


func set_size_of_array_wanted_from_string(size:String):
	if size.is_valid_int():
		self._size_to_reach=int(size)

func set_size_of_array_wanted(size:int):
	self._size_to_reach=size

func push_in_text_to_parse(text: String) -> void:
	var packed_byte_array := PackedByteArray()

	var byte_build: int = 0
	var bit_count: int = 0

	for i in range(text.length()):
		var character: String = text.substr(i, 1)
		if character != "0" and character != "1":
			continue

		byte_build = (byte_build << 1) | int(character)
		bit_count += 1

		if bit_count == 8:
			packed_byte_array.append(byte_build)
			byte_build = 0
			bit_count = 0

	if bit_count > 0:
		byte_build = byte_build << (8 - bit_count)
		packed_byte_array.append(byte_build)

	if _size_to_reach!=0:
		packed_byte_array.resize(_size_to_reach)
		
	on_parsed_text_to_packed_byte_array.emit(packed_byte_array)

	# # Debug output.
	# for byte in packed_byte_array:
	# 	print(
	# 		byte,
	# 		" - ",
	# 		String.num_int64(byte, 2).pad_zeros(8)
	# 	)
