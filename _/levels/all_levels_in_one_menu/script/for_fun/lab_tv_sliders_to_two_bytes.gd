class_name LabTvSlidersToTwoByteArray
extends Node

@export var _slider_0: Slider
@export var _slider_1: Slider

signal on_byte_value_changed(packed_byte_array: PackedByteArray)

var _last_value_0: int = -1
var _last_value_1: int = -1

func _ready() -> void:
	_slider_0.value_changed.connect(_on_slider_value_changed)
	_slider_1.value_changed.connect(_on_slider_value_changed)

func _on_slider_value_changed(percent_0_1: float) -> void:
	var int_value0: int = roundi(_slider_0.value * 255.0)
	var int_value1: int = roundi(_slider_1.value * 255.0)
	if int_value0 != _last_value_0 or int_value1 != _last_value_1:
		_last_value_0 = int_value0
		_last_value_1 = int_value1
		on_byte_value_changed.emit(PackedByteArray([int_value0, int_value1]))
