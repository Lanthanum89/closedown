extends SceneTree
## Plays every choice on nights 1 and 2 and checks that each morning reads in full
## and that every story fits on the teletext page.
## Run: godot --headless -s tests/story_test.gd
## On a fresh clone, run "godot --headless --import" once first.

const NIGHT_ONE = preload("res://scripts/night_one.gd")
const NIGHT_TWO = preload("res://scripts/night_two.gd")
const PAGE = preload("res://scripts/teletext_view.gd")
const WIDTH := 38  # stories are written from column 2 of 40

var failures := 0
var mornings := 0


func _initialize() -> void:
	_check_page(NIGHT_ONE.FAXES, "night 1")
	var first_nights := 0
	for one: Array in _all_picks(NIGHT_ONE.FAXES):
		for drew: bool in [false, true]:
			first_nights += 1
			var night_one := "night 1 %s drew=%s" % [one, drew]
			_check_morning(NIGHT_ONE.morning(one, drew), night_one)
			var faxes: Array = NIGHT_TWO.faxes(one, drew)
			_check_page(faxes, "night 2 after " + night_one)
			for two: Array in _all_picks(faxes):
				for drew_two: bool in [false, true]:
					_check_morning(NIGHT_TWO.morning(two, drew_two, one, drew),
						"night 2 %s drew=%s after %s" % [two, drew_two, night_one])
	check(first_nights == 48, "there are 48 possible first nights")
	print("%d first nights, %d mornings checked" % [first_nights, mornings])
	print("FAILURES: %d" % failures)
	quit(1 if failures else 0)


func check(ok: bool, what: String) -> void:
	if not ok:
		failures += 1
		printerr("FAIL: ", what)


## Every way to choose two faxes, in order, and a wording for each.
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


## One line of news for each of the three people, none of them blank.
func _check_morning(news: Array, what: String) -> void:
	mornings += 1
	check(news.size() == 3, "%s: expected 3 lines of news, got %d" % [what, news.size()])
	for item: String in news:
		check(item.strip_edges() != "", "%s: a blank line of news" % what)


## Each story is a title and two lines, short enough to fit and in characters the page can draw.
func _check_page(faxes: Array, what: String) -> void:
	for fax: Dictionary in faxes:
		for wording: Dictionary in fax.wordings:
			var where := "%s, %s/%s" % [what, fax.id, wording.id]
			check(wording.lines.size() == 2, "%s: needs exactly two lines" % where)
			for text: String in [wording.title] + wording.lines:
				check(text.length() <= WIDTH, "%s: '%s' is longer than %d" % [where, text, WIDTH])
				for character: String in text.to_upper():
					if character != " " and not PAGE.FONT.has(character):
						check(false, "%s: '%s' has no teletext character for '%s'" % [where, text, character])
