extends Control
## Week 1 spike: draw a picture on a teletext page and send it to air.

## Emitted in night mode once the page has aired and the player moves on.
signal finished(drew: bool)

## Set before adding to the tree when this page is part of a night.
var night_mode: bool = false

const HINT: String = "Pick a colour and draw with your finger or pen."

var _page: TeletextView
var _left: GridContainer
var _right: VBoxContainer
var _status: Label
var _send: Button
var _back: Button # night mode only: takes the page off air again
var _editing: Array[Button] = []


func _ready() -> void:
	_page = TeletextView.new()
	add_child(_page)
	_page.missed.connect(_say.bind("Draw inside the box."))

	_left = GridContainer.new()
	_left.columns = 2
	add_child(_left)
	var colours := ButtonGroup.new()
	# White first, black left out: the eraser does that job.
	for i: int in [7, 3, 6, 2, 5, 1, 4]:
		var swatch := _button(_left, "", func() -> void: _page.colour = i)
		swatch.custom_minimum_size = Vector2(36, 36)
		swatch.toggle_mode = true
		swatch.button_group = colours
		for state: Array in [["normal", "333333"], ["hover", "888888"], ["pressed", "ffffff"], ["hover_pressed", "ffffff"]]:
			var box := _box(TeletextView.PALETTE[i], Color(state[1]))
			# The chosen colour gets a thick white ring with a dark gap.
			if state[1] == "ffffff" and i == 7:
				box.border_color = Color("ff9d2e")
			swatch.add_theme_stylebox_override(state[0], box)
		swatch.button_pressed = i == _page.colour
		_editing.append(swatch)
	var eraser := _button(_left, "Rub\nout", func() -> void: _page.colour = TeletextView.ERASER)
	eraser.custom_minimum_size = Vector2(36, 36)
	eraser.add_theme_font_size_override("font_size", 9)
	eraser.toggle_mode = true
	eraser.button_group = colours
	_editing.append(eraser)

	_right = VBoxContainer.new()
	_right.add_theme_constant_override("separation", 6)
	add_child(_right)
	_editing.append(_button(_right, "Undo", _page.undo))
	_editing.append(_button(_right, "Clear", _page.clear))
	if not night_mode:
		_editing.append(_button(_right, "Phone", _ring))
	_send = _button(_right, "Send\nto air", _toggle_air)
	_send.custom_minimum_size.y = 52
	var orange := _box(Color("c2560c"), Color("ff9d2e"))
	for state: String in ["normal", "hover", "pressed"]:
		_send.add_theme_stylebox_override(state, orange)
	if night_mode:
		_back = _button(_right, "Keep\ndrawing", _set_air.bind(false))
		_back.custom_minimum_size.y = 52
		_back.visible = false

	_status = Label.new()
	_status.add_theme_font_size_override("font_size", 11)
	_status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	add_child(_status)
	_say(HINT)

	# Deferred: changing the game size during the resize itself leaves the picture
	# at the old size while clicks use the new one.
	get_viewport().size_changed.connect(_layout, CONNECT_DEFERRED)
	_layout.call_deferred()


## Lays tonight's two stories on the page, above the picture box. `prompt` is the line
## above the box on a night when somebody on the page has a use for a picture.
func set_stories(stories: Array, date: String, prompt: String = "") -> void:
	_page.lay_out(stories, date, prompt)
	_say("A picture is optional. Send it when you're ready.")


## Week 1 check that a Dialogue Manager conversation runs.
func _ring() -> void:
	if has_node("Call"):
		return
	var phone := preload("res://scripts/phone_call.gd").new(load("res://dialogue/irene.dialogue"))
	phone.name = "Call"
	add_child(phone)
	phone.custom_minimum_size.x = 400
	phone.set_anchors_and_offsets_preset(Control.PRESET_CENTER_BOTTOM, Control.PRESET_MODE_MINSIZE, 8)
	phone.grow_horizontal = Control.GROW_DIRECTION_BOTH
	phone.grow_vertical = Control.GROW_DIRECTION_BEGIN
	phone.start("irene_night_1")


## The page as it went to air. See TeletextView.aired().
func aired() -> Dictionary:
	return _page.aired()


func _toggle_air() -> void:
	if night_mode and _page.on_air:
		finished.emit(_page.has_drawing())
		return
	if not night_mode and not _page.on_air and not _page.has_drawing():
		_say("Draw something first.")
		return
	_set_air(not _page.on_air)


## Until the player moves on to the morning, the page can come off air for more drawing.
func _set_air(on: bool) -> void:
	_page.on_air = on
	for button: Button in _editing:
		button.disabled = on
		button.modulate.a = 0.3 if on else 1.0
	if night_mode:
		_send.text = "See the\nmorning" if on else "Send\nto air"
		_back.visible = on
	else:
		_send.text = "Keep\ndrawing" if on else "Send\nto air"
	if not on:
		_say(HINT)
	elif _page.has_drawing():
		# Any mark in the box counts as a picture, so say so: a stray tap is easy to miss.
		_say("ON AIR. Your picture is going out on page 388.")
	else:
		_say("ON AIR. Page 388 is being broadcast.")


func _say(text: String) -> void:
	_status.text = text


func _box(fill: Color, border: Color) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = fill
	box.border_color = border
	box.set_border_width_all(3)
	return box


func _button(parent: Control, text: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(68, 36)
	button.add_theme_font_size_override("font_size", 11)
	button.pressed.connect(action)
	parent.add_child(button)
	return button


## The visible area, minus any camera notch, in game pixels.
func _safe_rect() -> Rect2:
	var view: Rect2 = get_viewport_rect()
	if not OS.has_feature("mobile"):
		return view
	var safe := Rect2(DisplayServer.get_display_safe_area())
	var window := Vector2(DisplayServer.window_get_size())
	var scale_factor: float = minf(floorf(window.x / view.size.x), floorf(window.y / view.size.y))
	if scale_factor < 1.0 or safe.size.x <= 0:
		return view
	var border: Vector2 = (window - view.size * scale_factor) / 2.0
	return view.intersection(Rect2((safe.position - border) / scale_factor, safe.size / scale_factor))


func _layout() -> void:
	var safe: Rect2 = _safe_rect()
	_page.position = (safe.position + (safe.size - _page.size) / 2.0).floor()
	var gap: float = _page.position.x - safe.position.x
	_left.position = Vector2(safe.position.x + floorf((gap - 76) / 2.0), _page.position.y + 8)
	_right.position = Vector2(_page.position.x + _page.size.x + floorf((gap - 68) / 2.0), _page.position.y + 8)
	# The message sits on the empty row just under the drawing box.
	_status.position = Vector2(_page.position.x, _page.position.y + TeletextView.BOX.end.y * TeletextView.CELL.y - 1)
	_status.size = Vector2(_page.size.x, TeletextView.CELL.y)
