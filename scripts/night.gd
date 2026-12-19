extends Control
## One playable night: read the faxes, choose two, draw, broadcast, see the morning.

## The last night that is built. A save that has got past it waits for the next one.
const LAST_NIGHT: int = 3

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
		_button(column, "Read the faxes", _desk)
	elif loaded == GameState.Loaded.OK:
		if GameState.night <= LAST_NIGHT:
			_button(column, "Carry on", _carry_on)
		_button(column, "Start again", _start_again)
	else:
		_button(column, "Read the faxes", _desk)


func _start_again() -> void:
	GameState.reset()
	GameState.delete_save()
	_desk()


## Picks up at the night after the last saved morning.
func _carry_on() -> void:
	match GameState.night:
		2:
			_second_night()
		3:
			_third_night()
		_:
			_desk()


func _desk() -> void:
	if _night == 1:
		_faxes = NightOne.FAXES
	elif _night == 2:
		_faxes = NightTwo.faxes(GameState.first_picks, GameState.first_drew)
	else:
		_faxes = NightThree.faxes(GameState.standing, GameState.flags)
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
		stories.append(_wording(choice[0], choice[1]))
	# The weekend of 10 and 11 December 1994, then the Saturday after.
	var date: String = ["SAT 10 DEC 23:58", "SUN 11 DEC 23:57", NightThree.DATE][_night - 1]
	var prompt: String = NightThree.picture_prompt(_picks) if _night == 3 else NightOne.picture_prompt(_picks)
	page.set_stories(stories, date, prompt)
	page.finished.connect(_morning)


func _wording(id: String, wording_id: String) -> Dictionary:
	for fax: Dictionary in _faxes:
		if fax["id"] == id:
			for option: Dictionary in fax["wordings"]:
				if option["id"] == wording_id:
					return option
	return {}


func _second_night() -> void:
	_night = 2
	_picks = []
	_desk()


## Maureen hands over a week later. Night 3 reads only the standings and flags.
func _third_night() -> void:
	_night = 3
	_picks = []
	var column := _column(440)
	_text(column, "SATURDAY 17 DECEMBER 1994", 16, Color.YELLOW)
	_text(column, "Maureen: \"%s\"" % NightThree.HANDOVER, 12, Color.CYAN)
	_button(column, "Read the faxes", _desk)


func _morning(drew: bool) -> void:
	var page: Dictionary = _screen.aired()
	page["night"] = _night
	GameState.pages.append(page)
	GameState.night = _night + 1
	var column := _column(480)
	if _night == 3:
		var standing: Dictionary = GameState.standing.duplicate()
		_text(column, "THE THIRD MORNING", 16, Color.YELLOW)
		for item: String in NightThree.morning(_picks, drew, standing, GameState.flags):
			_text(column, item)
		var rings: bool = NightThree.irene_rings(_picks, drew, standing, GameState.flags)
		GameState.standing = NightThree.standings(_picks, drew, standing, GameState.flags)
		GameState.before = standing
		GameState.save()
		if rings:
			_answer = _button(column, "Irene is ringing. Answer it", _irene.bind("irene_night_3"))
		_button(column, "Start again from night 1", _intro)
		return

	if _night == 2:
		var first_picks: Array = GameState.first_picks
		var first_drew: bool = GameState.first_drew
		GameState.standing = NightTwo.standings(_picks, drew, first_picks, first_drew)
		GameState.flags["driver_thanked"] = NightTwo.driver_thanked(_picks, drew, first_picks, first_drew)
		GameState.flags["joyce_wrote"] = NightTwo.joyce_wrote(_picks, drew, first_picks, first_drew)
		GameState.save()
		_text(column, "THE SECOND MORNING", 16, Color.YELLOW)
		for item: String in NightTwo.morning(_picks, drew, first_picks, first_drew):
			_text(column, item)
		_text(column, "Maureen: \"That's two nights. They know someone's here now.\"", 12, Color.CYAN)
		_button(column, "Start night 3", _third_night)
		_button(column, "Start again from night 1", _intro)
		return

	GameState.first_picks = _picks.duplicate(true)
	GameState.first_drew = drew
	GameState.flags["recipe_for_one"] = NightOne.wording_chosen(_picks, "recipe") == "one"
	GameState.save()
	_text(column, "THE NEXT MORNING", 16, Color.YELLOW)
	for item: String in NightOne.morning(_picks, drew):
		_text(column, item)
	# Her call is about the printed recipe, so she only rings if it ran.
	if NightOne.wording_chosen(_picks, "recipe") != "":
		_answer = _button(column, "Irene is ringing. Answer it", _irene.bind("irene_night_1"))
	_button(column, "Start night 2", _second_night)
	_button(column, "Play night 1 again", _intro)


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
