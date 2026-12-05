class_name BossIntro
extends CanvasLayer

signal finished

const LINE_DURATION := 2.4
const DIALOGUE := [
	["Boss", "You brought a fishing rod down here?"],
	["Angler", "It got me this far."],
	["Boss", "Then hold on tight."],
]

var _line_index := 0

@onready var _speaker: Label = $Dialogue/Speaker
@onready var _line: Label = $Dialogue/Line
@onready var _timer: Timer = $LineTimer


func _ready() -> void:
	_show_line()


func _show_line() -> void:
	_speaker.text = DIALOGUE[_line_index][0]
	_line.text = DIALOGUE[_line_index][1]
	_timer.start(LINE_DURATION)


func _on_line_timeout() -> void:
	_line_index += 1
	if _line_index == DIALOGUE.size():
		_finish()
	else:
		_show_line()


func _finish() -> void:
	_timer.stop()
	finished.emit()
