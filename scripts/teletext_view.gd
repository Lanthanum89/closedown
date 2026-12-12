class_name TeletextView
extends Control
## A 40 x 24 teletext page. Each cell is either a character or a 2 x 3 mosaic.

const COLS: int = 40
const ROWS: int = 24
const CELL := Vector2i(12, 15)
const SUB := Vector2i(6, 5) # one mosaic block inside a cell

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

enum Tool { PAINT, ERASE, RECOLOUR }

signal painted

var tool: Tool = Tool.PAINT
var colour: int = 3
var drag_enabled: bool = true

var _chars: Array[String] = []
var _colours: PackedInt32Array = []
var _mosaic: PackedInt32Array = [] # one colour per sub-block, -1 is empty
var _last: Vector2 = Vector2.INF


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
	write(0, 0, "P388  NORTHLIGHT TEXT   SAT 12 DEC 23:58", 7)
	write(2, 2, "LOST AND FOUND", 3)
	write(2, 4, "LOST: SMALL BROWN DOG, ANSWERS TO", 7)
	write(2, 5, "PICKLE. LAST SEEN BY THE BUS DEPOT.", 7)
	write(2, 6, "RING 41 7706 AFTER SIX.", 6)
	write(2, 8, "DRAW PICKLE IN THE SPACE BELOW:", 2)
	write(2, 22, "NEXT: RECIPES 389    NOTICES 390", 6)
	queue_redraw()


func write(column: int, row: int, text: String, colour_index: int) -> void:
	for i: int in mini(text.length(), COLS - column):
		var index: int = row * COLS + column + i
		_chars[index] = text[i].to_upper()
		_colours[index] = colour_index


func mosaic_at(point: Vector2) -> int:
	var sub: Vector2i = Vector2i((point / Vector2(SUB)).floor())
	return _mosaic[sub.y * COLS * 2 + sub.x]


func colour_at_cell(column: int, row: int) -> int:
	return _colours[row * COLS + column]


func _apply(point: Vector2) -> void:
	if not Rect2(Vector2.ZERO, custom_minimum_size).has_point(point):
		return
	var cell: Vector2i = Vector2i((point / Vector2(CELL)).floor())
	var index: int = cell.y * COLS + cell.x
	if tool == Tool.RECOLOUR:
		# Recolour the whole word under the finger.
		if _chars[index] == " ":
			return
		var first: int = cell.x
		while first > 0 and _chars[cell.y * COLS + first - 1] != " ":
			first -= 1
		var last: int = cell.x
		while last < COLS - 1 and _chars[cell.y * COLS + last + 1] != " ":
			last += 1
		for x: int in range(first, last + 1):
			_colours[cell.y * COLS + x] = colour
	else:
		# Mosaics only go in empty cells, so text is never painted over.
		if _chars[index] != " ":
			return
		var sub: Vector2i = Vector2i((point / Vector2(SUB)).floor())
		_mosaic[sub.y * COLS * 2 + sub.x] = colour if tool == Tool.PAINT else -1
	queue_redraw()
	painted.emit()


## Touch and S Pen arrive here too, because Godot turns them into mouse events.
func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var button := event as InputEventMouseButton
		if button.button_index == MOUSE_BUTTON_LEFT:
			if button.pressed:
				_last = button.position
				_apply(button.position)
			else:
				_last = Vector2.INF
	elif event is InputEventMouseMotion and drag_enabled and _last != Vector2.INF:
		var motion := event as InputEventMouseMotion
		# Fill in the gaps so a fast stroke stays unbroken.
		var steps: int = maxi(1, ceili(_last.distance_to(motion.position) / 2.0))
		for i: int in range(1, steps + 1):
			_apply(_last.lerp(motion.position, float(i) / steps))
		_last = motion.position


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, custom_minimum_size), Color.BLACK)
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
