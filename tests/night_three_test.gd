extends SceneTree
## Night 3 on its own: every combination of standing and joyce_wrote going in, every
## pick and wording, with and without a picture. Checks that each morning reads in full,
## that every story fits on the page, that standings move by the rule, that a picture is
## Irene's alone, that night 2 can produce everything night 3 expects, and plays three
## whole runs from night 1.
## Run: godot --headless -s tests/night_three_test.gd
## On a fresh clone, run "godot --headless --import" once first.

const NIGHT_ONE = preload("res://scripts/night_one.gd")
const NIGHT_TWO = preload("res://scripts/night_two.gd")
const NIGHT_THREE = preload("res://scripts/night_three.gd")
const PAGE = preload("res://scripts/teletext_view.gd")
const WIDTH := 38  # stories are written from column 2 of 40
const LADDER: Array[String] = ["quiet", "civil", "close"]
const PEOPLE: Array[String] = ["jodie", "irene", "box41"]

var failures := 0
var mornings := 0
var endings_seen: Dictionary = {}  # "person/variant/treatment" for every way night 3 was seen to end


func _initialize() -> void:
	_check_prompt()
	var starts := 0
	for jodie: String in LADDER:
		for irene: String in LADDER:
			for box41: String in LADDER:
				for joyce_wrote: bool in [false, true]:
					starts += 1
					var standing: Dictionary = {"jodie": jodie, "irene": irene, "box41": box41}
					var flags: Dictionary = {"joyce_wrote": joyce_wrote}
					_check_night(standing, flags)
	check(starts == 54, "there are 54 ways into night 3")
	_check_endings()
	_check_reachable()
	_check_runs()
	print("%d ways in, %d mornings checked" % [starts, mornings])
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


## True if the page has a character for this. Works with either kind of page font.
func _drawable(character: String) -> bool:
	var font = PAGE.FONT
	if font is Dictionary:
		return font.has(character.to_upper())
	return font.has_char(character.unicode_at(0))


func _check_text(text: String, where: String) -> void:
	check(text.length() <= WIDTH, "%s: '%s' is longer than %d" % [where, text, WIDTH])
	for character: String in text:
		if character != " " and not _drawable(character):
			check(false, "%s: '%s' has no teletext character for '%s'" % [where, text, character])


func _check_night(standing: Dictionary, flags: Dictionary) -> void:
	var what := "night 3 from %s %s" % [standing, flags]
	var faxes: Array = NIGHT_THREE.faxes(standing, flags)
	check(faxes.size() == 3, "%s: expected 3 faxes, got %d" % [what, faxes.size()])
	for fax: Dictionary in faxes:
		check(fax.message.strip_edges() != "" and fax.from.strip_edges() != "", "%s, %s: no message" % [what, fax.id])
		check(fax.wordings.size() == 2, "%s, %s: expected a plain and a kind wording" % [what, fax.id])
		for wording: Dictionary in fax.wordings:
			var where := "%s, %s/%s" % [what, fax.id, wording.id]
			check(wording.lines.size() == 2, "%s: needs exactly two lines" % where)
			for text: String in [wording.title] + wording.lines:
				_check_text(text, where)

	for picks: Array in _all_picks(faxes):
		for drew: bool in [false, true]:
			var tonight := "%s, %s drew=%s" % [what, picks, drew]
			_check_morning(NIGHT_THREE.morning(picks, drew, standing, flags), tonight)
			var after: Dictionary = NIGHT_THREE.standings(picks, drew, standing, flags)
			for person: String in PEOPLE:
				var expected: String = _expected_standing(standing[person], NIGHT_ONE.wording_chosen(picks, person), drew and person == "irene")
				check(after.get(person, "") == expected, "%s: %s should be %s, got '%s'" % [tonight, person, expected, after.get(person, "")])
			var ended: Dictionary = NIGHT_THREE.outcomes(picks, drew, standing, flags)
			for person: String in ended:
				endings_seen["%s/%s" % [person, ended[person]]] = true

			# Irene rings if her story ran and she is not quiet afterwards.
			var rings: bool = NIGHT_ONE.wording_chosen(picks, "irene") != "" and after["irene"] != "quiet"
			check(NIGHT_THREE.irene_rings(picks, drew, standing, flags) == rings, "%s: Irene should %sring" % [tonight, "" if rings else "not "])

			# The picture is Irene's. Unless her story is plain, it changes nothing.
			if drew and NIGHT_ONE.wording_chosen(picks, "irene") != "plain":
				check(NIGHT_THREE.morning(picks, true, standing, flags) == NIGHT_THREE.morning(picks, false, standing, flags),
					"%s: a picture changed the morning when Irene's story was not plain" % tonight)
				check(after == NIGHT_THREE.standings(picks, false, standing, flags),
					"%s: a picture changed a standing when Irene's story was not plain" % tonight)


## The rule in docs/STORY.md, written out separately from the code: kind moves someone
## up a step, plain keeps them, left out moves them down. For Irene tonight, plain with
## a picture counts as kind.
func _expected_standing(was: String, wording: String, picture: bool) -> String:
	var step: int = LADDER.find(was)
	if wording == "kind" or (wording == "plain" and picture):
		step += 1
	elif wording == "":
		step -= 1
	return LADDER[clampi(step, 0, 2)]


## One line of news for each of the three people, none of them blank.
func _check_morning(news: Array, what: String) -> void:
	mornings += 1
	check(news.size() == 3, "%s: expected 3 lines of news, got %d" % [what, news.size()])
	for item: String in news:
		check(item.strip_edges() != "", "%s: a blank line of news" % what)
		check(not item.begins_with("NO NEWS"), "%s: an ending with no news written, '%s'" % [what, item])


## Every line written for night 3 can happen, and every ending that happens has a line.
func _check_endings() -> void:
	for person: String in PEOPLE:
		for ending: String in NIGHT_THREE.NEWS[person]:
			check(endings_seen.has("%s/%s" % [person, ending]), "%s/%s is written but never happens" % [person, ending])
	for seen: String in endings_seen:
		var person: String = seen.get_slice("/", 0)
		check(NIGHT_THREE.NEWS[person].has(seen.trim_prefix(person + "/")), "%s happens but has no news" % seen)


## The line above the picture box fits, can be drawn, and only shows for Irene's story.
func _check_prompt() -> void:
	_check_text(NIGHT_THREE.PICTURE_PROMPT, "the night 3 picture prompt")
	check(NIGHT_THREE.picture_prompt([["irene", "plain"], ["box41", "kind"]]) == NIGHT_THREE.PICTURE_PROMPT, "the prompt shows when Irene's story is on the page")
	check(NIGHT_THREE.picture_prompt([["jodie", "plain"], ["box41", "kind"]]) == "", "no prompt when Irene's story is left out")


## Everything night 3 can receive comes out of some night 2: each standing for each
## person, and Box 41 civil both with and without Joyce having written.
func _check_reachable() -> void:
	var expected: Dictionary = {
		"jodie": ["close", "civil", "quiet"],
		"irene": ["close", "civil", "quiet"],
		"box41": ["close", "civil_wrote", "civil_none", "quiet"],
	}
	var seen: Dictionary = {}
	for one: Array in _all_picks(NIGHT_ONE.FAXES):
		for drew: bool in [false, true]:
			for two: Array in _all_picks(NIGHT_TWO.faxes(one, drew)):
				for drew_two: bool in [false, true]:
					var standing: Dictionary = NIGHT_TWO.standings(two, drew_two, one, drew)
					var flags: Dictionary = {"joyce_wrote": NIGHT_TWO.joyce_wrote(two, drew_two, one, drew)}
					for person: String in PEOPLE:
						seen["%s/%s" % [person, NIGHT_THREE.variant(person, standing, flags)]] = true
	for person: String in expected:
		for variant: String in expected[person]:
			check(seen.has("%s/%s" % [person, variant]), "night 2 never leads to %s arriving as %s on night 3" % [person, variant])


## Plays nights 1, 2 and 3 the way night.gd does, and returns night 3's faxes, morning and standings.
func _play(one: Array, drew: bool, two: Array, drew_two: bool, three: Array, drew_three: bool) -> Dictionary:
	var standing: Dictionary = NIGHT_TWO.standings(two, drew_two, one, drew)
	var flags: Dictionary = {
		"driver_thanked": NIGHT_TWO.driver_thanked(two, drew_two, one, drew),
		"joyce_wrote": NIGHT_TWO.joyce_wrote(two, drew_two, one, drew),
	}
	var messages: Dictionary = {}
	for fax: Dictionary in NIGHT_THREE.faxes(standing, flags):
		messages[fax.id] = fax.message
	return {
		"messages": messages,
		"morning": NIGHT_THREE.morning(three, drew_three, standing, flags),
		"after": NIGHT_THREE.standings(three, drew_three, standing, flags),
	}


func _check_runs() -> void:
	# Kind to Jodie and Irene throughout, Box 41 always left out.
	var run: Dictionary = _play(
		[["dog", "jodie"], ["recipe", "one"]], false,
		[["dog", "jodie"], ["recipe", "invite"]], false,
		[["jodie", "kind"], ["irene", "kind"]], false)
	check(run.messages.jodie.begins_with("Pickle is HOME"), "kind run: Jodie should write close")
	check(run.messages.irene.contains("Pauline"), "kind run: Irene should write close")
	check(run.messages.box41.begins_with("BOX 41. No copy"), "kind run: Box 41 should be a slip, quiet")
	check(run.morning == [
		"Jodie has videoed the page. The cat's owner rang to say no offence taken.",
		"Pauline asked Irene the rest. It took all afternoon and most of a pot of tea.",
		"Box 41 stayed empty. Nobody reported it missing.",
	], "kind run: wrong morning, got %s" % [run.morning])
	check(run.after == {"jodie": "close", "irene": "close", "box41": "quiet"}, "kind run: wrong standings, got %s" % run.after)

	# Plain throughout, Jodie always left out, a picture on night 3.
	run = _play(
		[["box41", "same"], ["recipe", "fix"]], false,
		[["box41", "careful"], ["recipe", "method"]], false,
		[["box41", "plain"], ["irene", "plain"]], true)
	check(run.messages.jodie.begins_with("My daughter faxed you"), "plain run: Jodie's mum should write, quiet")
	check(run.messages.box41.begins_with("No replies to the advert"), "plain run: Box 41 should be civil with no replies")
	check(run.morning == [
		"Jodie's mum did not expect a reply, and did not get one.",
		"Someone at number 14 saw a plate of dumplings on the telly at 3 a.m. and came round in her coat to ask if they were real.",
		"One reply for the non-driver, from a man selling a car.",
	], "plain run: wrong morning, got %s" % [run.morning])
	check(run.after == {"jodie": "quiet", "irene": "close", "box41": "civil"}, "plain run: wrong standings, got %s" % run.after)

	# Joyce writes after night 1, and Box 41 stays polite on night 2.
	run = _play(
		[["box41", "true"], ["dog", "short"]], false,
		[["box41", "careful"], ["dog", "plain"]], false,
		[["box41", "kind"], ["jodie", "plain"]], false)
	check(run.messages.box41.contains("Dear Madam"), "Joyce run: Box 41 should have her letter on the mantelpiece")
	check(run.morning[2] == "A letter by first post: \"Nine? Send me the other eight.\"", "Joyce run: wrong Box 41 line, got '%s'" % run.morning[2])
	check(run.after.box41 == "close", "Joyce run: Box 41 should end close, got %s" % run.after.box41)
