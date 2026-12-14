extends SceneTree
## Plays every choice on nights 1 and 2 and checks that each morning reads in full,
## that every story fits on the teletext page, that a picture does the same job as the
## kind wording, and that everyone ends night 2 with a standing.
## Run: godot --headless -s tests/story_test.gd
## On a fresh clone, run "godot --headless --import" once first.

const NIGHT_ONE = preload("res://scripts/night_one.gd")
const NIGHT_TWO = preload("res://scripts/night_two.gd")
const PAGE = preload("res://scripts/teletext_view.gd")
const WIDTH := 38  # stories are written from column 2 of 40
const STANDINGS: Array[String] = ["close", "civil", "quiet"]

var failures := 0
var mornings := 0
var endings_seen: Dictionary = {}  # "person/ending" for every way night 2 was seen to end
var civil_box41_seen: Dictionary = {}  # joyce_wrote values seen when Box 41 ends night 2 civil


func _initialize() -> void:
	_check_page(NIGHT_ONE.FAXES, "night 1")
	_check_picture_rule()
	_check_prompt()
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
					var night_two := "night 2 %s drew=%s after %s" % [two, drew_two, night_one]
					_check_morning(NIGHT_TWO.morning(two, drew_two, one, drew), night_two)
					_check_standings(NIGHT_TWO.standings(two, drew_two, one, drew), night_two)
					var ended: Dictionary = NIGHT_TWO.outcomes(two, drew_two, one, drew)
					for person: String in ended:
						endings_seen["%s/%s" % [person, ended[person]]] = true
					_check_joyce(two, drew_two, one, drew, night_two)
	_check_endings()
	for wrote: bool in [false, true]:
		check(civil_box41_seen.has(wrote), "Box 41 can end night 2 civil with joyce_wrote=%s" % wrote)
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
		check(not item.begins_with("NO NEWS"), "%s: an ending with no news written, '%s'" % [what, item])


## Everyone ends night 2 close, civil or quiet.
func _check_standings(standing: Dictionary, what: String) -> void:
	check(standing.size() == 3, "%s: expected 3 standings, got %d" % [what, standing.size()])
	for person: String in NIGHT_TWO.PEOPLE:
		check(standing.get(person, "") in STANDINGS,
			"%s: %s has no standing, got '%s'" % [what, person, standing.get(person, "")])


## Every ending that is written can happen, and each has news and a standing.
func _check_endings() -> void:
	for person: String in NIGHT_TWO.PEOPLE:
		var news: Dictionary = NIGHT_TWO.NEWS[person]
		var standing: Dictionary = NIGHT_TWO.STANDING[person]
		for ending: String in news:
			check(standing.get(ending, "") in STANDINGS, "%s/%s has news but no standing" % [person, ending])
			check(endings_seen.has("%s/%s" % [person, ending]), "%s/%s is written but never happens" % [person, ending])
		for ending: String in standing:
			check(news.has(ending), "%s/%s has a standing but no news" % [person, ending])
	for seen: String in endings_seen:
		var parts: PackedStringArray = seen.split("/")
		check(NIGHT_TWO.NEWS[parts[0]].has(parts[1]), "%s happens but has no news" % seen)


## A picture does what Jodie's own words do and no more. Either finds a lead, and so
## does the top of the page. It takes both to bring Pickle home on night 1.
func _check_picture_rule() -> void:
	var cases: Array = [
		[[["dog", "jodie"], ["recipe", "fix"]], false, "home"],
		[[["dog", "short"], ["recipe", "fix"]], true, "home"],
		[[["dog", "jodie"], ["recipe", "fix"]], true, "home"],
		[[["dog", "short"], ["recipe", "fix"]], false, "lead"],
		[[["recipe", "fix"], ["dog", "jodie"]], false, "lead"],
		[[["recipe", "fix"], ["dog", "short"]], true, "lead"],
		[[["recipe", "fix"], ["dog", "jodie"]], true, "lead"],
		[[["recipe", "fix"], ["dog", "short"]], false, "missing"],
		[[["recipe", "fix"], ["box41", "same"]], true, "ignored"],
		[[["recipe", "fix"], ["box41", "same"]], false, "ignored"],
	]
	for case: Array in cases:
		var got: String = NIGHT_ONE.dog_state(case[0], case[1])
		check(got == case[2], "night 1 %s drew=%s: Pickle should be '%s', got '%s'" % [case[0], case[1], case[2], got])

	# With the kind wording on the page, the morning shows its line, not the picture's.
	var top: Array = [["dog", "jodie"], ["recipe", "fix"]]
	check(NIGHT_ONE.morning(top, true)[0] == NIGHT_ONE.morning(top, false)[0],
		"night 1: a picture changes Jodie's own words")
	var plain: Array = [["dog", "short"], ["recipe", "fix"]]
	check(NIGHT_ONE.morning(plain, true)[0] != NIGHT_ONE.morning(top, true)[0],
		"night 1: the picture line and the kind line should differ")

	# Night 2, Pickle still out after a night 1 that left him off the page.
	var before: Array = [["recipe", "fix"], ["box41", "same"]]
	var kind: Array = [["dog", "jodie"], ["recipe", "method"]]
	var facts: Array = [["dog", "plain"], ["recipe", "method"]]
	check(NIGHT_TWO.outcomes(kind, false, before, false)["jodie"] == "shed", "night 2: kind wording finds Pickle")
	check(NIGHT_TWO.outcomes(kind, true, before, false)["jodie"] == "shed", "night 2: a picture changes the kind wording")
	check(NIGHT_TWO.outcomes(facts, true, before, false)["jodie"] == "canteen", "night 2: plain with a picture finds Pickle")
	check(NIGHT_TWO.outcomes(facts, false, before, false)["jodie"] == "posters", "night 2: plain with no picture should not find Pickle")
	for drew: bool in [false, true]:
		check(NIGHT_TWO.standings(kind, drew, before, false)["jodie"] == "close", "night 2: kind wording leaves Jodie close")
	check(NIGHT_TWO.standings(facts, true, before, false)["jodie"] == "close", "night 2: plain with a picture leaves Jodie close")
	check(NIGHT_TWO.standings(facts, false, before, false)["jodie"] == "civil", "night 2: plain with no picture leaves Jodie civil")

	# The driver is thanked only if he found Pickle and the thank you ran.
	var found: Array = [["dog", "jodie"], ["recipe", "fix"]]
	check(NIGHT_TWO.driver_thanked(facts, false, found, false), "the driver is thanked when Jodie's thank you runs")
	check(not NIGHT_TWO.driver_thanked([["recipe", "method"], ["box41", "open"]], false, found, false),
		"the driver is not thanked when the thank you is left out")
	check(not NIGHT_TWO.driver_thanked(kind, false, before, false), "the driver is not thanked if he did not find Pickle")


## Joyce has written by the end of night 2 if Box 41's kind wording ran on either night:
## she answers "Make it sound like him" on night 1 and "Say it plainly" or "A brave reply"
## on night 2. Night 3's civil Box 41 needs both answers to be possible.
func _check_joyce(two: Array, drew_two: bool, one: Array, drew: bool, what: String) -> void:
	var expected: bool = NIGHT_ONE.wording_chosen(one, "box41") == "true" or NIGHT_ONE.wording_chosen(two, "box41") == "open"
	var got: bool = NIGHT_TWO.joyce_wrote(two, drew_two, one, drew)
	check(got == expected, "%s: joyce_wrote should be %s, got %s" % [what, expected, got])
	if NIGHT_TWO.standings(two, drew_two, one, drew)["box41"] == "civil":
		civil_box41_seen[got] = true


## The line above the picture box fits, can be drawn, and only shows for Jodie's story.
func _check_prompt() -> void:
	var prompt: String = NIGHT_ONE.PICTURE_PROMPT
	check(prompt.length() <= WIDTH, "the picture prompt is longer than %d" % WIDTH)
	for character: String in prompt.to_upper():
		if character != " " and not PAGE.FONT.has_char(character.unicode_at(0)):
			check(false, "the picture prompt has no teletext character for '%s'" % character)
	check(NIGHT_ONE.picture_prompt([["dog", "short"], ["recipe", "fix"]]) == prompt, "the prompt shows when Jodie's story is on the page")
	check(NIGHT_ONE.picture_prompt([["recipe", "fix"], ["box41", "same"]]) == "", "no prompt when Jodie's story is left out")


## Each story is a title and two lines, short enough to fit and in characters the page can draw.
func _check_page(faxes: Array, what: String) -> void:
	for fax: Dictionary in faxes:
		for wording: Dictionary in fax.wordings:
			var where := "%s, %s/%s" % [what, fax.id, wording.id]
			check(wording.lines.size() == 2, "%s: needs exactly two lines" % where)
			for text: String in [wording.title] + wording.lines:
				check(text.length() <= WIDTH, "%s: '%s' is longer than %d" % [where, text, WIDTH])
				for character: String in text:
					if character != " " and not PAGE.FONT.has_char(character.unicode_at(0)):
						check(false, "%s: '%s' has no teletext character for '%s'" % [where, text, character])
