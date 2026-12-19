extends SceneTree
## Drives night.gd itself, the way a player does: press the wordings, lay out the page,
## draw, send it to air, read the morning, answer Irene, start the next night. Covers
## what the other tests cannot reach: the screens, the save, "Carry on", the pages kept
## for each night, and the phone call. Also checks that every dialogue cue the game asks
## for is in dialogue/irene.dialogue.
## Run: godot --headless -s tests/night_flow_test.gd
## On a fresh clone, run "godot --headless --import" once first.

const NIGHT_ONE = preload("res://scripts/night_one.gd")
const NIGHT_TWO = preload("res://scripts/night_two.gd")
const NIGHT_THREE = preload("res://scripts/night_three.gd")
const PAGE = preload("res://scripts/teletext_view.gd")
const NIGHTS = preload("res://scripts/nights.gd")
const SAVE := "user://night_flow_test.save"

var failures := 0
var nights_played := 0
var calls_answered := 0
var night: Control
var state: Node


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	state = root.get_node("GameState")
	state.save_path = SAVE
	_check_cues()
	_check_table()
	await _check_whole_runs()
	await _check_named_run()
	await _check_carry_on()
	await _check_keep_drawing()
	await _check_broken_saves()
	_forget_save()
	print("%d nights played, %d calls answered" % [nights_played, calls_answered])
	print("FAILURES: %d" % failures)
	quit(1 if failures else 0)


func check(ok: bool, what: String) -> void:
	if not ok:
		failures += 1
		printerr("FAIL: ", what)


func _forget_save() -> void:
	for path: String in [SAVE, SAVE + ".broken"]:
		if FileAccess.file_exists(path):
			DirAccess.remove_absolute(path)


## Opens the game afresh, as if the app had just been started.
func _launch() -> void:
	if night:
		night.queue_free()
		await process_frame
	night = load("res://night.tscn").instantiate()
	root.add_child(night)
	await process_frame


func _buttons() -> Array:
	return night._screen.find_children("*", "Button", true, false)


func _texts() -> Array[String]:
	var all: Array[String] = []
	for label: Node in night._screen.find_children("*", "Label", true, false):
		all.append(label.text)
	return all


func _button(text: String) -> Button:
	for button: Button in _buttons():
		if button.text == text and button.is_visible_in_tree():
			return button
	return null


## Presses the button with this text, as a player would. False if it is missing or disabled.
func _press(text: String) -> bool:
	var button: Button = _button(text)
	if button == null or button.disabled:
		return false
	button.pressed.emit()
	await process_frame
	return true


func _all_picks(faxes: Array) -> Array:
	var all: Array = []
	for first: Dictionary in faxes:
		for second: Dictionary in faxes:
			if first.id == second.id:
				continue
			for a: Dictionary in first.wordings:
				for b: Dictionary in second.wordings:
					all.append([[first.id, a.id], [second.id, b.id]])
	return all


## Every cue the game asks Dialogue Manager for is a title in irene.dialogue.
func _check_cues() -> void:
	var titles: Dictionary = {}
	for line: String in FileAccess.get_file_as_string("res://dialogue/irene.dialogue").split("\n"):
		if line.begins_with("~ "):
			titles[line.trim_prefix("~ ").strip_edges()] = true
	# Every cue is written in the scripts as a literal like "irene_night_1".
	var asked: Array[String] = []
	var pattern := RegEx.create_from_string("\"([a-z]+_night_[0-9]+)\"")
	for file: String in DirAccess.get_files_at("res://scripts"):
		if file.ends_with(".gd"):
			for found: RegExMatch in pattern.search_all(FileAccess.get_file_as_string("res://scripts/" + file)):
				asked.append(found.get_string(1))
	check(asked.size() >= 2, "expected to find the cues the scripts ask for, found %s" % [asked])
	for cue: String in asked:
		check(titles.has(cue), "the game asks for '%s' but irene.dialogue has no such title" % cue)


## Every night in the table has the shape night.gd reads, and the nights run from 1
## with no gaps.
func _check_table() -> void:
	var table: Dictionary = NIGHTS.TABLE
	check(table.keys() == range(1, table.size() + 1), "the nights should be numbered 1 to %d, got %s" % [table.size(), table.keys()])
	for n: int in table:
		var script: GDScript = table[n]
		var constants: Dictionary = script.get_script_constant_map()
		for name: String in ["DATE", "HEADING", "HANDOVER", "MORNING_TITLE", "MORNING_NOTE", "SLOTS", "PICTURE", "FOOTER_CHOICE"]:
			check(constants.has(name), "night %d has no %s" % [n, name])
		check(constants.get("SLOTS") in [1, 2], "night %d: SLOTS should be 1 or 2" % n)
		check((constants.get("HANDOVER") == "") == (constants.get("HEADING") == ""), "night %d: a handover needs a heading, and only then" % n)
		var methods: Array = script.get_script_method_list().map(func(m: Dictionary) -> String: return m.name)
		for name: String in ["desk", "prompt", "news", "settle", "cue"]:
			check(name in methods, "night %d has no %s()" % [n, name])


## On the desk: press the wordings, lay out the page, draw if asked, send it, see the
## morning. Then checks the morning, the stored page and the save.
func _play_night(n: int, picks: Array, drew: bool, expected_news: Array) -> void:
	nights_played += 1
	var what := "night %d %s drew=%s" % [n, picks, drew]
	check(night._night == n, "%s: the game thinks it is night %d" % [what, night._night])
	for choice: Array in picks:
		var card: Dictionary = night._cards.get(choice[0], {})
		check(card.has("buttons"), "%s: no card for %s" % [what, choice[0]])
		if card.has("buttons"):
			card.buttons[choice[1]].pressed.emit()
	check(await _press("Lay out the page"), "%s: could not lay out the page" % what)
	var page: Control = night._screen
	var view: Control = page._page
	var spot: Vector2 = view.box_rect().get_center()
	if drew:
		_draw_at(view, spot)
	var picture: String = view.picture()
	check(await _press("Send\nto air"), "%s: could not send to air" % what)
	check(await _press("See the\nmorning"), "%s: could not see the morning" % what)

	var texts: Array[String] = _texts()
	for line: String in expected_news:
		check(line in texts, "%s: the morning should say '%s'" % [what, line])
	for text: String in texts:
		check(not text.begins_with("NO NEWS"), "%s: '%s'" % [what, text])

	# The page that went out is kept, and so is the save.
	var kept: Dictionary = state.pages.back() if not state.pages.is_empty() else {}
	check(state.pages.size() == n, "%s: expected %d pages kept, got %d" % [what, n, state.pages.size()])
	check(kept.get("night") == n, "%s: the last page kept is not tonight's" % what)
	var stories: Array = []
	for choice: Array in picks:
		var wording: Dictionary = night._wording(choice[0], choice[1])
		stories.append({"title": wording.title, "lines": wording.lines})
	check(kept.get("stories") == stories, "%s: the page kept has %s, expected %s" % [what, kept.get("stories"), stories])
	check(kept.get("picture") == picture, "%s: the picture kept is not the one drawn" % what)
	check(kept.get("picture", "").count(".") == (picture.length() - 1 if drew else picture.length()),
		"%s: expected %s in the picture kept" % [what, "one block" if drew else "nothing"])
	check(kept.get("footer") == PAGE.FOOTER and kept.get("date", "") != "", "%s: no date or footer on the page kept" % what)
	_check_save(what, n + 1)


## The save on disk holds exactly what is in memory.
func _check_save(what: String, next_night: int) -> void:
	check(state.night == next_night, "%s: next night should be %d, got %d" % [what, next_night, state.night])
	var memory: Dictionary = {
		"night": state.night, "first_picks": state.first_picks, "first_drew": state.first_drew,
		"standing": state.standing, "before": state.before, "flags": state.flags, "pages": state.pages,
	}
	memory = memory.duplicate(true)
	state.reset()
	check(state.load_run() == state.Loaded.OK, "%s: the save will not load" % what)
	var loaded: Dictionary = {
		"night": state.night, "first_picks": state.first_picks, "first_drew": state.first_drew,
		"standing": state.standing, "before": state.before, "flags": state.flags, "pages": state.pages,
	}
	for key: String in memory:
		check(loaded[key] == memory[key], "%s: %s saved as %s, was %s" % [what, key, loaded[key], memory[key]])


## A tap in the box, through the same input the player's finger uses.
func _draw_at(view: Control, spot: Vector2) -> void:
	var press := InputEventMouseButton.new()
	press.button_index = MOUSE_BUTTON_LEFT
	press.pressed = true
	press.position = spot
	view._gui_input(press)
	var release := press.duplicate()
	release.pressed = false
	view._gui_input(release)


## Answers Irene if she rings. While the call is up nothing else can be pressed; it
## ends cleanly, and then the morning's buttons work again.
func _answer_irene(what: String) -> void:
	var answer: Button = _button("Irene is ringing. Answer it")
	if answer == null:
		return
	var before: Array = []
	for button: Button in _buttons():
		if not button.disabled and button != answer:
			before.append(button)
	answer.pressed.emit()
	await process_frame
	await process_frame
	calls_answered += 1
	check(night._screen.has_node("Call"), "%s: the call did not start" % what)
	check(not answer.is_visible_in_tree(), "%s: the answer button is still there during the call" % what)
	for button: Button in before:
		check(button.disabled, "%s: '%s' can be pressed during the call" % [what, button.text])
	var spoken: Array[String] = []
	for i: int in 20:
		var call: Node = night._screen.get_node_or_null("Call")
		if call == null or call.is_queued_for_deletion():
			break
		var box: Node = call.get_node("Box")
		spoken.append(box._text.text)
		var choices: Array = box._choices.get_children().filter(func(c: Node) -> bool: return not c.is_queued_for_deletion())
		check(not choices.is_empty(), "%s: the call has no way on after '%s'" % [what, box._text.text])
		if choices.is_empty():
			break
		choices[0].pressed.emit()
		await process_frame
		await process_frame
	await process_frame
	check(not night._screen.has_node("Call"), "%s: the call never ended, after %s" % [what, spoken])
	check(spoken.size() >= 2, "%s: the call said too little: %s" % [what, spoken])
	for button: Button in before:
		check(not button.disabled, "%s: '%s' stays disabled after the call" % [what, button.text])


## The morning, worked out from the night scripts the same way night.gd should.
func _expected(n: int, picks: Array, drew: bool) -> Array:
	match n:
		1:
			return NIGHT_ONE.morning(picks, drew)
		2:
			return NIGHT_TWO.morning(picks, drew, state.first_picks, state.first_drew)
		_:
			return NIGHT_THREE.morning(picks, drew, state.standing, state.flags)


## Every first night, each followed by a night 2 and a night 3 chosen in turn, so every
## wording and every picture choice is pressed on each night somewhere.
func _check_whole_runs() -> void:
	var firsts: Array = []
	for picks: Array in _all_picks(NIGHT_ONE.FAXES):
		for drew: bool in [false, true]:
			firsts.append([picks, drew])
	for i: int in firsts.size():
		_forget_save()
		await _launch()
		check(await _press("Read the faxes"), "run %d: no 'Read the faxes' on a first launch" % i)
		var what := "run %d" % i
		var plan: Array = [firsts[i]]
		for n: int in [1, 2, 3]:
			var picks: Array = plan[n - 1][0]
			var drew: bool = plan[n - 1][1]
			var news: Array = _expected(n, picks, drew)
			await _play_night(n, picks, drew, news)
			await _answer_irene("%s night %d" % [what, n])
			if n < 3:
				check(await _press("Start night %d" % (n + 1)), "%s: no 'Start night %d'" % [what, n + 1])
				if n == 2:
					check(await _press("Read the faxes"), "%s: no 'Read the faxes' on night 3" % what)
				var choices: Array = _all_picks(night._faxes)
				plan.append([choices[(i * 7 + n) % choices.size()], (i + n) % 2 == 0])
		check(_button("Start again from night 1") != null, "%s: night 3's morning has no way back to the start" % what)


## Kind to Jodie and Irene throughout, Box 41 left out: the run night_three_test.gd
## checks, here played through the screens.
func _check_named_run() -> void:
	_forget_save()
	await _launch()
	await _press("Read the faxes")
	await _play_night(1, [["dog", "jodie"], ["recipe", "one"]], false,
		["A bus driver read Jodie's words at 1 a.m. and looked under the bench. Pickle is home."])
	await _press("Start night 2")
	await _play_night(2, [["dog", "jodie"], ["recipe", "invite"]], false, [])
	check(state.standing == {"jodie": "close", "irene": "close", "box41": "quiet"}, "named run: standings after night 2 are %s" % state.standing)
	await _press("Start night 3")
	await _press("Read the faxes")
	await _play_night(3, [["jodie", "kind"], ["irene", "kind"]], false, [
		"Jodie has videoed the page. The cat's owner rang to say no offence taken.",
		"Pauline asked Irene the rest. It took all afternoon and most of a pot of tea.",
		"Box 41 stayed empty. Nobody reported it missing.",
	])
	check(state.standing == {"jodie": "close", "irene": "close", "box41": "quiet"}, "named run: standings after night 3 are %s" % state.standing)


## Close the app after a morning, open it again, and carry on from the next night.
func _check_carry_on() -> void:
	_forget_save()
	await _launch()
	await _press("Read the faxes")
	var one: Array = [["box41", "true"], ["dog", "short"]]
	await _play_night(1, one, true, NIGHT_ONE.morning(one, true))
	await _launch()
	check(_button("Carry on") != null and _button("Start again") != null, "relaunch after night 1: expected Carry on and Start again")
	check(await _press("Carry on"), "relaunch after night 1: could not carry on")
	check(night._night == 2, "carry on after night 1 should be night 2, got %d" % night._night)
	var expected: Array = NIGHT_TWO.faxes(one, true)
	check(night._faxes == expected, "carry on: night 2's faxes do not follow night 1's picks")
	var two: Array = [["box41", "careful"], ["recipe", "method"]]
	await _play_night(2, two, false, NIGHT_TWO.morning(two, false, one, true))

	await _launch()
	check(await _press("Carry on"), "relaunch after night 2: could not carry on")
	check(await _press("Read the faxes"), "relaunch after night 2: no handover for night 3")
	check(night._night == 3, "carry on after night 2 should be night 3, got %d" % night._night)
	var flags: Dictionary = {"joyce_wrote": true, "driver_thanked": false, "recipe_for_one": false}
	check(state.flags == flags, "carry on: flags are %s, expected %s" % [state.flags, flags])
	var three: Array = [["box41", "kind"], ["irene", "plain"]]
	await _play_night(3, three, true, NIGHT_THREE.morning(three, true, state.standing, state.flags))
	await _answer_irene("carry on, night 3")
	check(state.pages.size() == 3, "carry on: expected 3 pages, got %d" % state.pages.size())

	# Past the last night that is built there is nothing to carry on to yet.
	await _launch()
	check(_button("Carry on") == null, "after night 3 there should be no Carry on yet")
	check(await _press("Start again"), "after night 3: no Start again")
	check(not FileAccess.file_exists(SAVE), "Start again should remove the save")
	check(night._night == 1 and state.pages.is_empty(), "Start again should begin at night 1 with no pages")


## A slip on "Send to air" can be taken back: keep drawing, then send again.
func _check_keep_drawing() -> void:
	_forget_save()
	await _launch()
	await _press("Read the faxes")
	night._cards["dog"].buttons["short"].pressed.emit()
	night._cards["recipe"].buttons["fix"].pressed.emit()
	await _press("Lay out the page")
	var view: Control = night._screen._page
	check(await _press("Send\nto air"), "keep drawing: could not send")
	check(night._screen._status.text == "ON AIR. Page 388 is being broadcast.", "on air with no picture: wrong line, '%s'" % night._screen._status.text)
	check(_button("Keep\ndrawing") != null, "keep drawing: no Keep drawing on air")
	check(await _press("Keep\ndrawing"), "keep drawing: could not take the page off air")
	check(not view.on_air, "keep drawing: the page is still on air")
	check(_button("Keep\ndrawing") == null, "keep drawing: the button should go once off air")
	check(not _button("Undo").disabled, "keep drawing: Undo should work again")
	_draw_at(view, view.box_rect().get_center())
	await _press("Send\nto air")
	check(night._screen._status.text == "ON AIR. Your picture is going out on page 388.", "on air with one block drawn: wrong line, '%s'" % night._screen._status.text)
	await _press("See the\nmorning")
	check(state.first_drew, "keep drawing: the picture drawn after Keep drawing did not count")
	check(NIGHT_ONE.dog_state(state.first_picks, state.first_drew) == "home", "keep drawing: Pickle should be home")


## A save that cannot be read says so and starts a new run, without crashing.
func _check_broken_saves() -> void:
	for contents: String in ["not json at all", "{\"version\": 99, \"night\": 2}", "{\"version\": 1, \"night\": \"two\"}", ""]:
		_forget_save()
		var file := FileAccess.open(SAVE, FileAccess.WRITE)
		file.store_string(contents)
		file.close()
		await _launch()
		var what := "broken save '%s'" % contents
		check("The saved game could not be read, so this is a new one." in _texts(), "%s: no message" % what)
		check(_button("Carry on") == null, "%s: offers Carry on" % what)
		check(FileAccess.file_exists(SAVE + ".broken"), "%s: the broken save was not kept to one side" % what)
		check(state.night == 1 and state.pages.is_empty(), "%s: did not start a new run" % what)
		check(await _press("Read the faxes"), "%s: cannot start" % what)
		await _launch()
		check(not ("The saved game could not be read, so this is a new one." in _texts()), "%s: the message shows twice" % what)
