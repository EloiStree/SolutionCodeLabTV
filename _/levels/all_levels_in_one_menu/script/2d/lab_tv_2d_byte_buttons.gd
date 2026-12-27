
class_name LabTV2dByteButtons
extends Node


signal on_byte_changed_as_integer(value:int)
signal on_byte_changed_as_integer_with_previous(previous:int, value:int)


@export var _bit_0: LabTV2dBitButton
@export var _bit_1: LabTV2dBitButton
@export var _bit_2: LabTV2dBitButton
@export var _bit_3: LabTV2dBitButton	
@export var _bit_4: LabTV2dBitButton
@export var _bit_5: LabTV2dBitButton
@export var _bit_6: LabTV2dBitButton
@export var _bit_7: LabTV2dBitButton

@export var _byte_int_value: int
@export var _byte_int_value_debug: Label

func _ready() -> void:
	_bit_0.on_value_changed.connect(_update_byte_int_value)
	_bit_1.on_value_changed.connect(_update_byte_int_value)
	_bit_2.on_value_changed.connect(_update_byte_int_value)
	_bit_3.on_value_changed.connect(_update_byte_int_value)
	_bit_4.on_value_changed.connect(_update_byte_int_value)
	_bit_5.on_value_changed.connect(_update_byte_int_value)
	_bit_6.on_value_changed.connect(_update_byte_int_value)
	_bit_7.on_value_changed.connect(_update_byte_int_value)
	_update_byte_int_value()

func _update_byte_int_value() -> void:
	var value = 0
	value |= int(_bit_0.get_current_value()) << 7
	value |= int(_bit_1.get_current_value()) << 6
	value |= int(_bit_2.get_current_value()) << 5
	value |= int(_bit_3.get_current_value()) << 4
	value |= int(_bit_4.get_current_value()) << 3
	value |= int(_bit_5.get_current_value()) << 2
	value |= int(_bit_6.get_current_value()) << 1
	value |= int(_bit_7.get_current_value()) << 0
	var previous_value = _byte_int_value
	_byte_int_value = value
	if _byte_int_value_debug:
		_byte_int_value_debug.text = str(value)
	if previous_value != _byte_int_value:
		on_byte_changed_as_integer.emit(_byte_int_value)
		on_byte_changed_as_integer_with_previous.emit(previous_value, _byte_int_value)
	

func submit_current_value() -> void:
	_update_byte_int_value()

func get_current_value_as_integer() -> int:
	return _byte_int_value

func get_current_value_as_binary_string() -> String:
	var value = ""
	value += "1" if _bit_0.get_current_value() else "0"
	value += "1" if _bit_1.get_current_value() else "0"
	value += "1" if _bit_2.get_current_value() else "0"
	value += "1" if _bit_3.get_current_value() else "0"
	value += "1" if _bit_4.get_current_value() else "0"
	value += "1" if _bit_5.get_current_value() else "0"
	value += "1" if _bit_6.get_current_value() else "0"
	value += "1" if _bit_7.get_current_value() else "0"
	return value

func get_current_value_as_packed_byte_array() -> PackedByteArray:
	var byte_array = PackedByteArray()
	byte_array.append(_byte_int_value)
	return byte_array
