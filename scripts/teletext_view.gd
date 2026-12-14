class_name TeletextView
extends Control
## A 40 x 24 teletext page. Each cell is either a character or a 2 x 3 mosaic.

const COLS: int = 40
const ROWS: int = 24
const CELL := Vector2i(12, 15)
const SUB := Vector2i(6, 5) # one mosaic block inside a cell
## The box the player can draw in, in character cells.
const BOX := Rect2i(2, 8, 36, 13)
## The row just above the box, where a night's picture prompt goes.
const PROMPT_ROW: int = 7

# The eight teletext colours, in the usual order.
const PALETTE: Array[Color] = [
	Color("000000"), Color("ff0000"), Color("00ff00"), Color("ffff00"),
	Color("0000ff"), Color("ff00ff"), Color("00ffff"), Color("ffffff"),
]

# 5 x 7 capitals; each number is one row, high bit on the left.
const FONT: Dictionary = {
	"A": [14,17,17,31,17,17,17], "B": [30,17,17,30,17,17,30], "C": [14,17,16,16,16,17,14],
	"D": [30,17,17,17,17,17,30], "E": [31,16,16,30,16,16,31], "F": [31,16,16,30,16,16,16],
	"G": [14,17,16,23,17,17,15], "H": [17,17,17,31,17,17,17], "I": [14,4,4,4,4,4,14],
	"J": [7,2,2,2,2,18,12], "K": [17,18,20,24,20,18,17], "L": [16,16,16,16,16,16,31],
	"M": [17,27,21,21,17,17,17], "N": [17,25,21,19,17,17,17], "O": [14,17,17,17,17,17,14],
	"P": [30,17,17,30,16,16,16], "Q": [14,17,17,17,21,18,13], "R": [30,17,17,30,20,18,17],
	"S": [15,16,16,14,1,1,30], "T": [31,4,4,4,4,4,4], "U": [17,17,17,17,17,17,14],
	"V": [17,17,17,17,17,10,4], "W": [17,17,17,21,21,21,10], "X": [17,17,10,4,10,17,17],
	"Y": [17,17,10,4,4,4,4], "Z": [31,1,2,4,8,16,31],
	"0": [14,17,19,21,25,17,14], "1": [4,12,4,4,4,4,14], "2": [14,17,1,2,4,8,31],
	"3": [31,2,4,2,1,17,14], "4": [2,6,10,18,31,2,2], "5": [31,16,30,1,1,17,14],
	"6": [6,8,16,30,17,17,14], "7": [31,1,2,4,8,8,8], "8": [14,17,17,14,17,17,14],
	"9": [14,17,17,15,1,2,12],
	".": [0,0,0,0,0,12,12], ",": [0,0,0,0,12,4,8], ":": [0,12,12,0,12,12,0],
	"!": [4,4,4,4,4,0,4], "?": [14,17,1,2,4,0,4], "-": [0,0,0,31,0,0,0],
	"'": [12,4,8,0,0,0,0], "/": [0,1,2,4,8,16,0], "£": [6,9,8,28,8,8,31],
}

## Emitted when someone taps the page outside the drawing box.
signal missed

const ERASER: int = -1

var colour: int = 3
## While on air the grid is hidden and nothing can be changed.
var on_air: bool = false:
	set(value):
		on_air = value
		_last = Vector2.INF
		_show_prompt()
		queue_redraw()

var _chars: Array[String] = []
var _colours: PackedInt32Array = []
var _mosaic: PackedInt32Array = [] # one colour per sub-block, -1 is empty
var _last: Vector2 = Vector2.INF
var _history: Array[PackedInt32Array] = [] # the drawing before each stroke
var _prompt: String = "" # tonight's line above the box; not broadcast


func _init() -> void:
	custom_minimum_size = Vector2(COLS * CELL.x, ROWS * CELL.y)
	size = custom_minimum_size
	reset()


func reset() -> void:
	_chars.resize(COLS * ROWS)
	_chars.fill(" ")
	_colours.resize(COLS * ROWS)
	_colours.fill(7)
	_mosaic.resize(COLS * 2 * ROWS * 3)
	_mosaic.fill(-1)
	_history.clear()
	write(0, 0, "P388  NORTHLIGHT TEXT   SAT 10 DEC 23:58", 7)
	write(2, 2, "LOST: SMALL BROWN DOG, ANSWERS TO", 7)
	write(2, 3, "PICKLE. LAST SEEN BY THE BUS DEPOT.", 7)
	write(2, 4, "RING 41 7706 AFTER SIX.", 6)
	write(2, 6, "DRAW PICKLE IN THE BOX:", 2)
	write(2, 22, "NEXT: RECIPES 389    NOTICES 390", 6)
	queue_redraw()


func write(column: int, row: int, text: String, colour_index: int) -> void:
	for i: int in mini(text.length(), COLS - column):
		var index: int = row * COLS + column + i
		_chars[index] = text[i].to_upper()
		_colours[index] = colour_index


## Replaces the text with a night's stories, leaving the picture box free.
## `prompt` is written above the box while the page is being composed.
func lay_out(stories: Array, date: String, prompt: String = "") -> void:
	_prompt = prompt
	_chars.fill(" ")
	write(0, 0, "P388  NORTHLIGHT TEXT   " + date, 7)
	for i: int in stories.size():
		var top: int = 1 + i * 3
		write(2, top, stories[i]["title"], 3 if i == 0 else 6)
		for line: int in stories[i]["lines"].size():
			write(2, top + 1 + line, stories[i]["lines"][line], 7)
	write(2, 22, "NEXT: RECIPES 389    NOTICES 390", 6)
	_show_prompt()
	queue_redraw()


## The prompt is an instruction to whoever is composing, so it comes off the page on air.
func _show_prompt() -> void:
	if _prompt == "":
		return
	write(2, PROMPT_ROW, " ".repeat(COLS - 2), 2)
	if not on_air:
		write(2, PROMPT_ROW, _prompt, 2)


func box_rect() -> Rect2:
	return Rect2(BOX.position * CELL, BOX.size * CELL)


func mosaic_at(point: Vector2) -> int:
	var sub: Vector2i = Vector2i((point / Vector2(SUB)).floor())
	return _mosaic[sub.y * COLS * 2 + sub.x]


func has_drawing() -> bool:
	return _mosaic.count(-1) != _mosaic.size()


func undo() -> void:
	if not on_air and not _history.is_empty():
		_mosaic = _history.pop_back()
		queue_redraw()


func clear() -> void:
	if on_air or not has_drawing():
		return
	_history.append(_mosaic.duplicate())
	_mosaic.fill(-1)
	queue_redraw()


func _apply(point: Vector2) -> void:
	if not box_rect().has_point(point):
		return
	var sub: Vector2i = Vector2i((point / Vector2(SUB)).floor())
	_mosaic[sub.y * COLS * 2 + sub.x] = colour
	queue_redraw()


## Touch and S Pen arrive here too, because Godot turns them into mouse events.
func _gui_input(event: InputEvent) -> void:
	if on_air:
		return
	if event is InputEventMouseButton:
		var button := event as InputEventMouseButton
		if button.button_index != MOUSE_BUTTON_LEFT:
			return
		if not button.pressed:
			_last = Vector2.INF
		elif box_rect().has_point(button.position):
			_history.append(_mosaic.duplicate())
			_last = button.position
			_apply(button.position)
		else:
			missed.emit()
	elif event is InputEventMouseMotion and _last != Vector2.INF:
		var motion := event as InputEventMouseMotion
		# Fill in the gaps so a fast stroke stays unbroken.
		var steps: int = maxi(1, ceili(_last.distance_to(motion.position) / 2.0))
		for i: int in range(1, steps + 1):
			_apply(_last.lerp(motion.position, float(i) / steps))
		_last = motion.position


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, custom_minimum_size), Color.BLACK)
	if not on_air:
		# A faint dot grid and a frame show where you can draw.
		var box: Rect2 = box_rect()
		for y: int in range(1, BOX.size.y * 3):
			for x: int in range(1, BOX.size.x * 2):
				draw_rect(Rect2(box.position + Vector2(x, y) * Vector2(SUB), Vector2.ONE), Color("404040"))
		draw_rect(box.grow(2), Color("808080"), false, 1.0)
	for y: int in ROWS * 3:
		for x: int in COLS * 2:
			var c: int = _mosaic[y * COLS * 2 + x]
			if c >= 0:
				draw_rect(Rect2(Vector2(x, y) * Vector2(SUB), Vector2(SUB)), PALETTE[c])
	for row: int in ROWS:
		for column: int in COLS:
			var index: int = row * COLS + column
			if not FONT.has(_chars[index]):
				continue
			var origin := Vector2(column * CELL.x + 1, row * CELL.y)
			var glyph: Array = FONT[_chars[index]]
			for gy: int in 7:
				for gx: int in 5:
					if int(glyph[gy]) & (16 >> gx):
						draw_rect(Rect2(origin + Vector2(gx * 2, gy * 2), Vector2(2, 2)), PALETTE[_colours[index]])
