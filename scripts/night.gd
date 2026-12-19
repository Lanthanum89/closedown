extends Control
## One playable night: read the faxes, choose two, draw, broadcast, see the morning.

var _screen: Control
var _night: int = 1
var _faxes: Array[Dictionary] = []
var _picks: Array = [] # [fax id, wording id], top of the page first
var _cards: Dictionary = {}
var _go: Button
var _answer: Button # the morning's "Irene is ringing" button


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


## The opening screen. It reads the save, so a run carries on from its last morning.
func _intro() -> void:
	_night = 1
	_picks = []
	GameState.reset()
	var loaded: GameState.Loaded = GameState.load_run()
	var column := _column(440)
	_text(column, "NORTHLIGHT TEXT, WINTER 1994", 16, Color.YELLOW)
	_text(column, "The station's text pages close in spring. Until then, the night shift is yours.")
	_text(column, "Maureen: \"Three came in tonight. There's room for two. Pick who gets on the telly, and how you say it. They'll be watching.\"", 12, Color.CYAN)
	if loaded == GameState.Loaded.BROKEN:
		# Kept to one side rather than deleted, in case it can be mended.
		DirAccess.rename_absolute(GameState.save_path, GameState.save_path + ".broken")
		GameState.reset()
		_text(column, "The saved game could not be read, so this is a new one.", 11, Color.RED)
		_button(column, "Read the faxes", _start_night.bind(1))
	elif loaded == GameState.Loaded.OK:
		# A save that has got past the last night built waits for the next one.
		if Nights.has(GameState.night):
			_button(column, "Carry on", _start_night.bind(GameState.night))
		_button(column, "Start again", _start_again)
	else:
		_button(column, "Read the faxes", _start_night.bind(1))


func _start_again() -> void:
	GameState.reset()
	GameState.delete_save()
	_start_night(1)


## Maureen's handover, if tonight has one, then the desk.
func _start_night(night: int) -> void:
	_night = night
	_picks = []
	var tonight: GDScript = Nights.of(night)
	if tonight.HANDOVER == "":
		_desk()
		return
	var column := _column(440)
	_text(column, tonight.HEADING, 16, Color.YELLOW)
	_text(column, "Maureen: \"%s\"" % tonight.HANDOVER, 12, Color.CYAN)
	_button(column, "Read the faxes", _desk)


func _desk() -> void:
	_faxes = Nights.of(_night).desk(GameState)
	var column := _column(624)
	_text(column, "Choose two. The first you pick goes at the top of the page.", 12, Color.YELLOW)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 6)
	column.add_child(row)
	_cards = {}
	for fax: Dictionary in _faxes:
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
	elif _picks.size() < _slots():
		_picks.append([id, wording_id])
	_refresh_desk()


func _refresh_desk() -> void:
	for id: String in _cards:
		var status: Label = _cards[id]["status"]
		var chosen: String = ""
		status.text = "Left out" if _picks.size() == _slots() else " "
		for i: int in _picks.size():
			if _picks[i][0] == id:
				chosen = _picks[i][1]
				status.text = "Top of the page" if i == 0 else "Second story"
		for wording_id: String in _cards[id]["buttons"]:
			var button: Button = _cards[id]["buttons"][wording_id]
			button.set_pressed_no_signal(wording_id == chosen)
			button.disabled = chosen == "" and _picks.size() == _slots()
	_go.disabled = _picks.size() != _slots()


## How many stories fit on tonight's page.
func _slots() -> int:
	return Nights.of(_night).SLOTS


func _compose() -> void:
	if _picks.size() != _slots():
		return
	var page: Control = preload("res://main.tscn").instantiate()
	page.night_mode = true
	_show(page)
	var stories: Array = []
	for choice: Array in _picks:
		stories.append(_wording(choice[0], choice[1]))
	var tonight: GDScript = Nights.of(_night)
	page.set_stories(stories, tonight.DATE, tonight.prompt(_picks))
	page.finished.connect(_morning)


func _wording(id: String, wording_id: String) -> Dictionary:
	for fax: Dictionary in _faxes:
		if fax["id"] == id:
			for option: Dictionary in fax["wordings"]:
				if option["id"] == wording_id:
					return option
	return {}


## The morning: one line for each person, then the standings and flags are settled and
## the run is saved. news() and cue() read the state from before tonight.
func _morning(drew: bool) -> void:
	var tonight: GDScript = Nights.of(_night)
	var page: Dictionary = _screen.aired()
	page["night"] = _night
	GameState.pages.append(page)
	var news: Array[String] = tonight.news(_picks, drew, GameState)
	var cue: String = tonight.cue(_picks, drew, GameState)
	tonight.settle(_picks, drew, GameState)
	GameState.night = _night + 1
	GameState.save()

	var column := _column(480)
	_text(column, tonight.MORNING_TITLE, 16, Color.YELLOW)
	for item: String in news:
		_text(column, item)
	if tonight.MORNING_NOTE != "":
		_text(column, "Maureen: \"%s\"" % tonight.MORNING_NOTE, 12, Color.CYAN)
	if cue != "":
		_answer = _button(column, "Irene is ringing. Answer it", _irene.bind(cue))
	if Nights.has(_night + 1):
		_button(column, "Start night %d" % (_night + 1), _start_night.bind(_night + 1))
	_button(column, "Play night 1 again" if _night == 1 else "Start again from night 1", _intro)


## The call takes over the morning until it ends: its button goes, and nothing else
## on the screen can be pressed, so the screen cannot be freed while the call waits.
func _irene(cue: String) -> void:
	if _screen.has_node("Call"):
		return
	_answer.hide()
	var held: Array[Button] = []
	for button: Node in _screen.find_children("*", "Button", true, false):
		if not button.disabled:
			button.disabled = true
			held.append(button)
	var phone := preload("res://scripts/phone_call.gd").new(load("res://dialogue/irene.dialogue"))
	phone.name = "Box"
	phone.custom_minimum_size.x = 400
	var centre := CenterContainer.new()
	centre.name = "Call"
	centre.add_child(phone)
	_screen.add_child(centre)
	phone.tree_exited.connect(func() -> void:
		centre.queue_free()
		for button: Button in held:
			if is_instance_valid(button):
				button.disabled = false)
	phone.start(cue)
