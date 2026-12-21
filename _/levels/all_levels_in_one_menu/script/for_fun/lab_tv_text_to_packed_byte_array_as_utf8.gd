
class_name LabTvTextToPackedByteArrayAsUtf8
extends Node

signal on_parsed_text_to_packed_byte_array(
	packed_byte_array: PackedByteArray
)

@export var _text_edit: Array[TextEdit]
@export var _button_submit: Button


func _ready() -> void:
	if _button_submit != null:
		_button_submit.pressed.connect(
			push_in_text_to_parse_pointed_by_inspector
		)


func push_in_text_to_parse_pointed_by_inspector() -> void:
	for text_edit in _text_edit:
		if text_edit != null:
			push_in_text_to_parse(text_edit.text)



func push_in_text_to_parse(text: String) -> void:
	var packed_byte_array := PackedByteArray()
	packed_byte_array = text.to_utf8_buffer()
	on_parsed_text_to_packed_byte_array.emit(packed_byte_array)
