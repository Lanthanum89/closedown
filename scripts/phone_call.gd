extends PanelContainer
## A small speech box for a phone call. Week 4 replaces it with a teletext-style one.

var _resource: DialogueResource
var _line: DialogueLine
var _name: Label
var _text: Label
var _choices: VBoxContainer


func _init(resource: DialogueResource) -> void:
	_resource = resource


func _ready() -> void:
	var box := StyleBoxFlat.new()
	box.bg_color = Color("101030")
	box.border_color = Color("00ffff")
	box.set_border_width_all(2)
	box.set_content_margin_all(10)
	add_theme_stylebox_override("panel", box)
	var column := VBoxContainer.new()
	add_child(column)
	_name = _label(column, Color("ffff00"))
	_text = _label(column, Color.WHITE)
	_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_choices = VBoxContainer.new()
	column.add_child(_choices)


func start(cue: String) -> void:
	_show_line(await DialogueManager.get_next_dialogue_line(_resource, cue))


func _label(parent: Control, colour: Color) -> Label:
	var label := Label.new()
	label.add_theme_font_size_override("font_size", 13)
	label.add_theme_color_override("font_color", colour)
	parent.add_child(label)
	return label


func _show_line(line: DialogueLine) -> void:
	if line == null:
		queue_free()
		return
	_line = line
	_name.text = line.character
	_text.text = line.text
	for child: Node in _choices.get_children():
		child.queue_free()
	if line.responses.is_empty():
		_choice("Continue", line.next_id)
	else:
		for response: DialogueResponse in line.responses:
			_choice(response.text, response.next_id)


func _choice(text: String, next_id: String) -> void:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size.y = 32
	button.add_theme_font_size_override("font_size", 12)
	button.pressed.connect(func() -> void:
		_show_line(await DialogueManager.get_next_dialogue_line(_resource, next_id)))
	_choices.add_child(button)
