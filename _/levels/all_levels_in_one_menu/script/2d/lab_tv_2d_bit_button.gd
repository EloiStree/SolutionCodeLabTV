class_name LabTV2dBitButton
extends Node

signal on_value_changed_with_value(new_value: bool)
signal on_value_changed()
signal on_value_submitted(new_value: bool)

@export var _current_value:bool
@export var _linked_button:Button

func _ready() -> void:
	_set_button_text_with_inspector_value()
	_linked_button.pressed.connect(_on_button_pressed)

func emit_current_value() -> void:
	on_value_submitted.emit(_current_value)

func _set_button_text_with_inspector_value() -> void:
	_set_button_text(_current_value)

func _set_button_text(value: bool) -> void:
	_linked_button.text = str("1" if value else "0")

func _on_button_pressed() -> void:
	_current_value = !_current_value
	_set_button_text(_current_value)
	on_value_changed_with_value.emit(_current_value)
	on_value_changed.emit()

	

func get_current_value() -> bool:
	return _current_value
