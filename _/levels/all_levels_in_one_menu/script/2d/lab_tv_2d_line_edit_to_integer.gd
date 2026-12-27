
class_name LabTv2dLineEditToInteger
extends Node

signal on_integer_value_changed(value:int)
signal on_integer_value_submitted(value:int)

@export var _linked_line_edit:LineEdit
@export var _optional_linked_button:Button
var _current_value:int

func _ready():
	if _linked_line_edit:
		_linked_line_edit.text_changed.connect(_on_line_edit_text_changed)
	if _optional_linked_button:
		_optional_linked_button.pressed.connect(submit_integer_in_line_edit)

func _on_line_edit_text_changed(new_text:String):
	if new_text.is_valid_int():
		var value = int(new_text)
		if _current_value != value:
			_current_value = value
			on_integer_value_changed.emit(value)
	else:
		_current_value = 0


func submit_integer_in_line_edit():
	on_integer_value_submitted.emit(_current_value)
