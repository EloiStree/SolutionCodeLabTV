class_name LabTvSendTextEditAtButtonClick
extends Node


signal on_text_submitted(text_to_send)

@export var _text_edit_to_send:TextEdit
@export var _button_to_click:Button

func _ready() -> void:
	_button_to_click.pressed.connect(_on_button_pressed)

func _on_button_pressed() -> void:
	if _text_edit_to_send:
		on_text_submitted.emit(_text_edit_to_send.text)
