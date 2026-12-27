class_name LabTv2dFourBytesButtons
extends Node

signal on_packed_bytes_requested(pack:PackedByteArray)

@export var _byte_button_0: LabTV2dByteButtons
@export var _byte_button_1: LabTV2dByteButtons
@export var _byte_button_2: LabTV2dByteButtons
@export var _byte_button_3: LabTV2dByteButtons

@export var _send_one_byte:Button
@export var _send_two_byte:Button
@export var _send_three_byte:Button
@export var _send_four_byte:Button

func _ready() -> void:
	if _send_one_byte:
		_send_one_byte.pressed.connect(_send_one_byte_pressed)
	if _send_two_byte:
		_send_two_byte.pressed.connect(_send_two_byte_pressed)
	if _send_three_byte:
		_send_three_byte.pressed.connect(_send_three_byte_pressed)
	if _send_four_byte:
		_send_four_byte.pressed.connect(_send_four_byte_pressed)

func _send_one_byte_pressed() -> void:
	_byte_button_0.submit_current_value()
	on_packed_bytes_requested.emit(PackedByteArray([_byte_button_0.get_current_value_as_integer()]))

func _send_two_byte_pressed() -> void:
	_byte_button_0.submit_current_value()
	_byte_button_1.submit_current_value()
	on_packed_bytes_requested.emit(PackedByteArray([
		_byte_button_0.get_current_value_as_integer(),
		_byte_button_1.get_current_value_as_integer()
	]))

func _send_three_byte_pressed() -> void:
	_byte_button_0.submit_current_value()
	_byte_button_1.submit_current_value()
	_byte_button_2.submit_current_value()
	on_packed_bytes_requested.emit(PackedByteArray([
		_byte_button_0.get_current_value_as_integer(),
		_byte_button_1.get_current_value_as_integer(),
		_byte_button_2.get_current_value_as_integer()
	]))

func _send_four_byte_pressed() -> void:
	_byte_button_0.submit_current_value()
	_byte_button_1.submit_current_value()
	_byte_button_2.submit_current_value()
	_byte_button_3.submit_current_value()
	on_packed_bytes_requested.emit(PackedByteArray([
		_byte_button_0.get_current_value_as_integer(),
		_byte_button_1.get_current_value_as_integer(),
		_byte_button_2.get_current_value_as_integer(),
		_byte_button_3.get_current_value_as_integer()
	]))
