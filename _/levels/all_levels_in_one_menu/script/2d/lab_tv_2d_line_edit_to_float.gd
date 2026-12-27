
class_name LabTv2dLineEditToFloat
extends Node

signal on_float_value_changed(value:float)
signal on_float_value_submitted(value:float)

@export var _linked_line_edit:LineEdit
@export var _optional_linked_submit:Button
var _current_value:float

func _ready():
	if _linked_line_edit:
		_linked_line_edit.text_changed.connect(_on_line_edit_text_changed)
	if _optional_linked_submit:
		_optional_linked_submit.pressed.connect(submit_float_in_line_edit)

func _on_line_edit_text_changed(new_text:String):
	
	if new_text.is_valid_float():
		var value = float(new_text)
		if _current_value != value:
			_current_value = value
			on_float_value_changed.emit(value)
	else:
		_current_value = 0.0
	


func submit_float_in_line_edit():
	on_float_value_submitted.emit(_current_value)
