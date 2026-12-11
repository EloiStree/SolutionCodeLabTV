class_name LabTvButtonToSubmitAbstract
extends Button
@export var _button_name: String = "Level 0000"
@export var _submit_node: LabTvSolutionAbstractSubmitNode
		
func _ready() -> void:
	if _submit_node==null:
		push_error("Missing level submition")
	text = _button_name
	pressed.connect(_on_button_pressed)

func _on_button_pressed() -> void:
	_submit_node.submit_solution()

	
