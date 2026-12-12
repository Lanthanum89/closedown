extends Control
## Week 1 spike: can a finger, S Pen and mouse all compose comfortably on one page?

var _page: TeletextView
var _info: Label
var _left: VBoxContainer
var _right: VBoxContainer
var _last_input: String = "none yet"


func _ready() -> void:
	_page = TeletextView.new()
	add_child(_page)
	_left = _column()
	_right = _column()

	var colours := ButtonGroup.new()
	var grid := GridContainer.new()
	grid.columns = 2
	_left.add_child(grid)
	for i: int in TeletextView.PALETTE.size():
		var swatch := _button(grid, "", colours, func() -> void: _page.colour = i)
		swatch.custom_minimum_size = Vector2(36, 36)
		swatch.add_theme_stylebox_override("normal", _box(TeletextView.PALETTE[i], Color("555555")))
		swatch.add_theme_stylebox_override("hover", _box(TeletextView.PALETTE[i], Color("aaaaaa")))
		swatch.add_theme_stylebox_override("pressed", _box(TeletextView.PALETTE[i], Color("ff9d2e")))
		swatch.add_theme_stylebox_override("hover_pressed", _box(TeletextView.PALETTE[i], Color("ff9d2e")))
		swatch.button_pressed = i == _page.colour

	var tools := ButtonGroup.new()
	var names: Array[String] = ["Paint", "Erase", "Recolour"]
	for i: int in names.size():
		var b := _button(_right, names[i], tools, func() -> void: _page.tool = i as TeletextView.Tool)
		b.button_pressed = i == 0
	var drag := _button(_right, "Drag: on", null, Callable())
	drag.toggle_mode = true
	drag.button_pressed = true
	drag.toggled.connect(func(on: bool) -> void:
		_page.drag_enabled = on
		drag.text = "Drag: on" if on else "Drag: off")
	_button(_right, "Reset", null, _page.reset)
	_button(_right, "Phone", null, _ring)

	_info = Label.new()
	_info.add_theme_font_size_override("font_size", 8)
	add_child(_info)
	get_window().size_changed.connect(_fit)
	_fit()


## Godot's integer scaling leaves borders on 16:10 screens, so pick the game size
## ourselves: the largest whole-number scale that fits, then fill the window with it.
func _fit() -> void:
	var window: Vector2i = get_window().size
	var times: int = maxi(1, mini(window.x / 640, window.y / 360))
	get_window().content_scale_size = window / times
	_layout.call_deferred()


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
	phone.start("irene_night_3")


func _column() -> VBoxContainer:
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 6)
	add_child(column)
	return column


func _box(fill: Color, border: Color) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = fill
	box.border_color = border
	box.set_border_width_all(3)
	return box


func _button(parent: Control, text: String, group: ButtonGroup, action: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.focus_mode = Control.FOCUS_ALL
	button.custom_minimum_size = Vector2(68, 36)
	button.add_theme_font_size_override("font_size", 11)
	if group:
		button.toggle_mode = true
		button.button_group = group
	if action.is_valid():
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
	_info.position = Vector2(safe.position.x + 2, safe.end.y - 56)
	_show_info()


func _show_info() -> void:
	var view := Vector2i(get_viewport_rect().size)
	var window: Vector2i = DisplayServer.window_get_size()
	var times: int = mini(window.x / view.x, window.y / view.y)
	_info.text = "%dx%d x%d\n%dx%d\ninput:\n%s" % [view.x, view.y, times, window.x, window.y, _last_input]


func _input(event: InputEvent) -> void:
	# Shows what the device is really sending, to compare finger, pen and mouse.
	var kind: String = ""
	if event is InputEventScreenTouch:
		kind = "touch"
	elif event is InputEventMouseButton and event.device != InputEvent.DEVICE_ID_EMULATION:
		kind = "mouse/pen"
	if kind != "" and kind != _last_input:
		_last_input = kind
		_show_info()
