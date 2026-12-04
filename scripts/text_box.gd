extends CanvasLayer
## A Pokemon-style text box at the bottom of the screen for tips and messages
signal closed  # sent when the player closes the last message

const TEXT_COLOR := Color(0.15, 0.15, 0.25)

var queue: Array[Dictionary] = []
var seen_tips: Dictionary = {}  # ids of tutorial tips the player has already seen
var current_tip_text := ""

@onready var panel: PanelContainer = $PanelContainer  # the white box
@onready var label: Label = $PanelContainer/Content/Label
@onready var images: HBoxContainer = $PanelContainer/Content/Images
@onready var warning_image: TextureRect = $PanelContainer/Content/Images/Warning
@onready var attack_image: TextureRect = $PanelContainer/Content/Images/Attack


func _ready() -> void:  # runs once when the game starts
	process_mode = Node.PROCESS_MODE_ALWAYS
	layer = 10  # draw above other UI like the fishing minigame
	panel.position = Vector2(8, 128)
	panel.size = Vector2(304, 44)  # almost the full width, tall enough for a few lines
	var style := StyleBoxFlat.new()
	style.bg_color = Color.WHITE  # white background
	style.border_color = TEXT_COLOR
	style.set_border_width_all(2)  # 2 pixel border on every side
	style.set_corner_radius_all(3)  # slightly rounded corners
	style.set_content_margin_all(6)
	panel.add_theme_stylebox_override("panel", style)
	label.add_theme_color_override("font_color", TEXT_COLOR)  # dark text on the white box
	label.add_theme_font_size_override("font_size", 8)
	label.custom_minimum_size.x = 292  
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART  # wrap long text onto the next line
	images.hide()
	hide()
	for preview in [warning_image, attack_image]:
		preview.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		preview.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		preview.custom_minimum_size = Vector2(0, 72)
		preview.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	GameState.input_device_changed.connect(_refresh_tip_text)
	hide()


func show_message(text: String, warning: Texture2D = null, attack: Texture2D = null) -> void:
	queue.append({"text": text, "warning": warning, "attack": attack})
	if not visible:
		_show_next()


func show_tip_once(id: String, text: String, warning: Texture2D = null, attack: Texture2D = null) -> void:
	if seen_tips.has(id):
		return
	seen_tips[id] = true
	show_message(text, warning, attack)


func _show_next() -> void:
	if queue.is_empty():
		hide()
		get_tree().paused = false
		closed.emit()
		return

	var page: Dictionary = queue.pop_front()
	current_tip_text = page["text"]
	_refresh_tip_text()
	warning_image.texture = page["warning"]
	attack_image.texture = page["attack"]

	var has_images := warning_image.texture != null and attack_image.texture != null
	images.visible = has_images
	panel.position = Vector2(8, 35 if has_images else 128)
	panel.size = Vector2(304, 44)

	show()
	get_tree().paused = true


func _input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("interact"):
		get_viewport().set_input_as_handled()
		_show_next()

func _refresh_tip_text() -> void:
	var controller: bool = GameState.using_controller
	label.text = current_tip_text \
		.replace("{interact}", "A / ✕" if controller else "E") \
		.replace("{hook}", "A / ✕" if controller else "Space") \
		.replace("{attack}", "RB / R1" if controller else "J") \
		.replace("{dodge}", "B / ○" if controller else "Space") \
		.replace("{move}", "the left stick or D-pad" if controller else "WASD or the arrow keys")
