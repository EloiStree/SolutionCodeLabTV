class_name LabTvSlidersToEightByteArray
extends Node

@export var _slider_0: Slider
@export var _slider_1: Slider
@export var _slider_2: Slider
@export var _slider_3: Slider
@export var _slider_4: Slider
@export var _slider_5: Slider
@export var _slider_6: Slider
@export var _slider_7: Slider

signal on_byte_value_changed(packed_byte_array: PackedByteArray)

var _last_value_0: int = -1
var _last_value_1: int = -1
var _last_value_2: int = -1
var _last_value_3: int = -1
var _last_value_4: int = -1
var _last_value_5: int = -1
var _last_value_6: int = -1
var _last_value_7: int = -1

func _ready() -> void:
	_slider_0.value_changed.connect(_on_slider_value_changed)
	_slider_1.value_changed.connect(_on_slider_value_changed)
	_slider_2.value_changed.connect(_on_slider_value_changed)
	_slider_3.value_changed.connect(_on_slider_value_changed)
	_slider_4.value_changed.connect(_on_slider_value_changed)
	_slider_5.value_changed.connect(_on_slider_value_changed)
	_slider_6.value_changed.connect(_on_slider_value_changed)
	_slider_7.value_changed.connect(_on_slider_value_changed)

func _on_slider_value_changed(percent_0_1: float) -> void:
	var int_value0: int = roundi(_slider_0.value * 255.0)
	var int_value1: int = roundi(_slider_1.value * 255.0)
	var int_value2: int = roundi(_slider_2.value * 255.0)
	var int_value3: int = roundi(_slider_3.value * 255.0)
	var int_value4: int = roundi(_slider_4.value * 255.0)
	var int_value5: int = roundi(_slider_5.value * 255.0)
	var int_value6: int = roundi(_slider_6.value * 255.0)
	var int_value7: int = roundi(_slider_7.value * 255.0)

	if int_value0 != _last_value_0 or int_value1 != _last_value_1 or int_value2 != _last_value_2 or int_value3 != _last_value_3 or int_value4 != _last_value_4 or int_value5 != _last_value_5 or int_value6 != _last_value_6 or int_value7 != _last_value_7:
		_last_value_0 = int_value0
		_last_value_1 = int_value1
		_last_value_2 = int_value2
		_last_value_3 = int_value3
		_last_value_4 = int_value4
		_last_value_5 = int_value5
		_last_value_6 = int_value6
		_last_value_7 = int_value7
		on_byte_value_changed.emit(PackedByteArray([int_value0, int_value1, int_value2, int_value3, int_value4, int_value5, int_value6, int_value7]))

