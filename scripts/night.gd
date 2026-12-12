extends Control
## One playable night: read the faxes, choose two, draw, broadcast, see the morning.

var _screen: Control
var _picks: Array = [] # [fax id, wording id], top of the page first
var _cards: Dictionary = {}
var _go: Button


func _ready() -> void:
	_intro()


## Replaces the current screen with a new one.
func _show(screen: Control) -> void:
	if _screen:
		_screen.queue_free()
		remove_child(_screen)
	_screen = screen
	add_child(screen)
	screen.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)


func _column(width: int) -> VBoxContainer:
	var centre := CenterContainer.new()
	var column := VBoxContainer.new()
	column.custom_minimum_size.x = width
	column.add_theme_constant_override("separation", 8)
	centre.add_child(column)
	_show(centre)
	return column


func _text(parent: Control, text: String, size: int = 12, colour: Color = Color.WHITE) -> Label:
	var label := Label.new()
	label.text = text
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", colour)
	parent.add_child(label)
	return label


func _button(parent: Control, text: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size.y = 32
	button.add_theme_font_size_override("font_size", 11)
	button.pressed.connect(action)
	parent.add_child(button)
	return button


func _intro() -> void:
	_picks = []
	GameState.flags.clear()
	GameState.warmth.clear()
	var column := _column(440)
	_text(column, "NORTHLIGHT TEXT, WINTER 1994", 16, Color.YELLOW)
	_text(column, "The station's text pages close in spring. Until then, the night shift is yours.")
	_text(column, "Maureen: \"Three came in tonight. There's room for two. Pick who gets on the telly, and how you say it. They'll be watching.\"", 12, Color.CYAN)
	_button(column, "Read the faxes", _desk)


func _desk() -> void:
	var column := _column(624)
	_text(column, "Choose two. The first you pick goes at the top of the page.", 12, Color.YELLOW)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 6)
	column.add_child(row)
	_cards = {}
	for fax: Dictionary in NightOne.FAXES:
		var card := VBoxContainer.new()
		card.custom_minimum_size.x = 204
		row.add_child(card)
		_text(card, fax["from"], 11, Color.CYAN)
		_text(card, fax["message"], 11).custom_minimum_size.y = 108
		var buttons: Dictionary = {}
		for option: Dictionary in fax["wordings"]:
			var button := _button(card, option["label"], pick.bind(fax["id"], option["id"]))
			button.toggle_mode = true
			buttons[option["id"]] = button
		var status := _text(card, "", 11, Color.GREEN)
		status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		_cards[fax["id"]] = {"buttons": buttons, "status": status}
	_go = _button(column, "Lay out the page", _compose)
	_refresh_desk()


## Choosing a wording puts that fax on the page; choosing it again takes it off.
func pick(id: String, wording_id: String) -> void:
	var at: int = -1
	for i: int in _picks.size():
		if _picks[i][0] == id:
			at = i
	if at >= 0 and _picks[at][1] == wording_id:
		_picks.remove_at(at)
	elif at >= 0:
		_picks[at][1] = wording_id
	elif _picks.size() < 2:
		_picks.append([id, wording_id])
	_refresh_desk()


func _refresh_desk() -> void:
	for id: String in _cards:
		var status: Label = _cards[id]["status"]
		var chosen: String = ""
		status.text = "Left out" if _picks.size() == 2 else " "
		for i: int in _picks.size():
			if _picks[i][0] == id:
				chosen = _picks[i][1]
				status.text = "Top of the page" if i == 0 else "Second story"
		for wording_id: String in _cards[id]["buttons"]:
			var button: Button = _cards[id]["buttons"][wording_id]
			button.set_pressed_no_signal(wording_id == chosen)
			button.disabled = chosen == "" and _picks.size() == 2
	_go.disabled = _picks.size() != 2


func _compose() -> void:
	if _picks.size() != 2:
		return
	var page: Control = preload("res://main.tscn").instantiate()
	page.night_mode = true
	_show(page)
	var stories: Array = []
	for choice: Array in _picks:
		stories.append(NightOne.wording(choice[0], choice[1]))
	page.set_stories(stories)
	page.finished.connect(_morning)


func _morning(drew: bool) -> void:
	for choice: Array in _picks:
		if choice == ["recipe", "one"]:
			GameState.flags["recipe_for_one"] = true
	var column := _column(480)
	_text(column, "THE NEXT MORNING", 16, Color.YELLOW)
	for item: String in NightOne.morning(_picks, drew):
		_text(column, item)
	# Her call is about the printed recipe, so she only rings if it ran.
	for choice: Array in _picks:
		if choice[0] == "recipe":
			_button(column, "Irene is ringing. Answer it", _irene)
	_button(column, "Play the night again", _intro)


func _irene() -> void:
	if _screen.has_node("Call"):
		return
	var phone := preload("res://scripts/phone_call.gd").new(load("res://dialogue/irene.dialogue"))
	phone.name = "Call"
	phone.custom_minimum_size.x = 400
	var centre := CenterContainer.new()
	centre.name = "Call"
	phone.name = "Box"
	centre.add_child(phone)
	_screen.add_child(centre)
	phone.tree_exited.connect(centre.queue_free)
	phone.start("irene_night_3")
