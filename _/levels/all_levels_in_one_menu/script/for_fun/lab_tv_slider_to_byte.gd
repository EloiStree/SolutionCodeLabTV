class_name LabTvSliderToByte
extends Node

@export var _slider: Slider

signal on_byte_value_changed(packed_byte_array: PackedByteArray)

var _last_value: int = -1

func _ready() -> void:
	_slider.connect("value_changed", Callable(self, "_on_slider_value_changed"))

func _on_slider_value_changed(percent_0_1: float) -> void:
	var int_value: int = roundi(percent_0_1 * 255.0)
	if int_value != _last_value:
		_last_value = int_value
		on_byte_value_changed.emit(PackedByteArray([int_value]))
