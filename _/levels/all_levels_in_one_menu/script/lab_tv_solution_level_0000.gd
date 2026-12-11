class_name LabTvSolutionLevel0000
extends LabTvSolutionAbstractSubmitNode

@export var _sender: LabTvSendBytesToUdpTarget
@export var _message_to_send: String = "Hello World"


func submit_solution():
	print("Submitting solution for LabTvSolutionLevel0000")
	_sender.send_text_as_utf8_to_target(_message_to_send)
