class_name NightTwo
extends RefCounted
## Night 2: the same three people, answering what you did on night 1. Placeholder text.

## What every night in Nights.TABLE has. See scripts/nights.gd.
const DATE: String = "SUN 11 DEC 23:57"
const HEADING: String = "" # night 2 follows straight on, with no handover
const HANDOVER: String = ""
const MORNING_TITLE: String = "THE SECOND MORNING"
const MORNING_NOTE: String = "That's two nights. They know someone's here now."
const SLOTS: int = 2
const PICTURE: String = "dog" # the picture is Jodie's
const FOOTER_CHOICE: bool = false


static func _option(id: String, label: String, title: String, first: String, second: String) -> Dictionary:
	return {"id": id, "label": label, "title": title, "lines": [first, second]}


## `picks` and `drew` are night 1's choices.
static func faxes(picks: Array, drew: bool) -> Array[Dictionary]:
	return [
		_dog(NightOne.dog_state(picks, drew)),
		_recipe(NightOne.wording_chosen(picks, "recipe")),
		_box41(NightOne.wording_chosen(picks, "box41")),
	]


static func _dog(state: String) -> Dictionary:
	if state == "home":
		return {"id": "dog", "from": "Fax from Jodie, with a paw print",
			"message": "PICKLE IS HOME! A bus man found him. Can you say thank you to him on the telly? He would not tell me his name.",
			"wordings": [
				_option("plain", "A short thank you", "PICKLE IS HOME", "Jodie thanks the bus driver who", "found him. Good boy, Pickle."),
				_option("jodie", "Print all of her joy", "TO THE BUS MAN WITH NO NAME", "You are the best one on the buses.", "Love from Jodie and Pickle."),
			]}
	var messages: Dictionary = {
		"lead": "I looked by the canal and he was not there. A man said he saw him again. Please can Pickle go on the telly one more time?",
		"missing": "Nobody rang. Mum says he might not come back. Please can you put him on again. I can tell you he has one white foot.",
		"ignored": "I watched till the screen went funny and Pickle was not on. Did you get my fax? He has been out two nights now.",
	}
	return {"id": "dog", "from": "Fax from Jodie, age 9", "message": messages[state],
		"wordings": [
			_option("plain", "Stick to the facts", "STILL MISSING: PICKLE", "Small, brown, one white foot.", "Ring 41 7706 at any hour."),
			_option("jodie", "Let Jodie ask", "PICKLE HAS BEEN OUT TWO NIGHTS", "He has one white foot. Please look", "in your shed. Ring Jodie 41 7706."),
		]}


static func _recipe(yesterday: String) -> Dictionary:
	var message: String = "You never ran my correction. I don't know why I ring. Forty years I made that for him. Still, somebody should get it right."
	if yesterday == "one":
		message = "I made it for one. It was all right. Better than all right. There's a woman next door who eats out of tins. How do I make it for two?"
	elif yesterday == "fix":
		message = "You fixed the suet. Good. I made it for four out of habit and there's three portions sat in my fridge looking at me."
	return {"id": "recipe", "from": "Answerphone: Irene, 3 a.m.", "message": message,
		"wordings": [
			_option("method", "Print the plain recipe", "DUMPLINGS, SERVES TWO", "4 oz flour, 2 oz suet, pinch salt.", "Simmer 20 minutes. Do not peek."),
			_option("invite", "Add an invitation", "MADE TOO MANY DUMPLINGS?", "Knock next door. Somebody there", "may be eating out of a tin."),
		]}


static func _box41(yesterday: String) -> Dictionary:
	var message: String = "You left me off. Perhaps that's a kindness. If there's room tonight, run it. If not, I shan't write again."
	if yesterday == "true":
		message = "Someone wrote. A woman who does the crossword. I have drafted nine replies. Can you print one so I can't take it back?"
	elif yesterday == "same":
		message = "No replies, as usual. I don't own a car, if I'm honest. I sold it in June. Could you take that bit out?"
	var options: Array[Dictionary] = [
		_option("careful", "Keep it careful", "BOX 41", "Gent, 50s, no car after all,", "still seeks lively lady."),
		_option("open", "Say it plainly", "BOX 41", "I sold the car. I like walking.", "Would you like to come?"),
	]
	if yesterday == "true":
		options = [
			_option("careful", "A polite reply", "BOX 41 REPLIES", "Thank you for your letter.", "I enjoy crosswords also."),
			_option("open", "A brave reply", "BOX 41 TO THE CROSSWORD LADY", "7 across has beaten me all week.", "Tea on Saturday?"),
		]
	return {"id": "box41", "from": "Letter: Box 41", "message": message, "wordings": options}


const PEOPLE: Array[String] = ["jodie", "irene", "box41"]

## The morning's line for each way night 2 can end, by person.
const NEWS: Dictionary = {
	"jodie": {
		"thanked": "A driver on the number 6 taped your page to his cab window.",
		"unthanked": "Jodie's thank you never aired. The bus driver does not know a girl slept well.",
		"gave_up": "Jodie did not send another fax. Her mum rang to ask us to stop her hoping.",
		"shed": "Three people checked their sheds. One found Pickle, cold and very pleased.",
		"canteen": "Someone matched your drawing to a dog asleep in the depot canteen. Pickle is home.",
		"posters": "Two calls, neither of them Pickle. Jodie has started drawing posters.",
	},
	"irene": {
		"invited": "Irene knocked next door with a covered bowl. They talked until the milk float came.",
		"second_plate": "Irene cooked for two and then did not know who the second plate was for.",
		"unplugged": "Two nights without a word from us. Irene has unplugged the answerphone.",
		"hung_up": "Irene rang once, listened to the tape hiss and put the phone down.",
	},
	"box41": {
		"yes": "The answer to 7 across came by fax at 2 a.m., followed by the word 'Yes'.",
		"company": "A reply for Box 41. 'I never wanted a car. I wanted the company.'",
		"polite": "The crossword lady wrote back politely. They may stay polite for some time.",
		"no_replies": "No replies. He says the car was the only interesting thing about him.",
		"lapsed": "His reply never ran. The crossword lady thinks he changed his mind.",
		"silent": "Box 41 did not write again.",
	},
}

## How each ending leaves that person with the night desk: "close", "civil" or "quiet".
## Night 3 starts from this. The table is in docs/STORY.md.
const STANDING: Dictionary = {
	"jodie": {
		"thanked": "close", "unthanked": "close", "shed": "close", "canteen": "close",
		"posters": "civil", "gave_up": "quiet",
	},
	"irene": {
		"invited": "close", "second_plate": "civil", "hung_up": "civil", "unplugged": "quiet",
	},
	"box41": {
		"yes": "close", "company": "close", "polite": "civil", "no_replies": "civil",
		"lapsed": "civil", "silent": "quiet",
	},
}


## How night 2 ended for each person, as a short name. The morning's news and the
## standings are both read from this. `before` and `drew_before` are night 1's choices.
static func outcomes(picks: Array, drew: bool, before: Array, drew_before: bool) -> Dictionary:
	var ended: Dictionary = {}

	var tonight: String = NightOne.wording_chosen(picks, "dog")
	if NightOne.dog_state(before, drew_before) == "home":
		ended["jodie"] = "thanked" if tonight != "" else "unthanked"
	elif tonight == "":
		ended["jodie"] = "gave_up"
	elif tonight == "jodie":
		# With her own words on the page, a picture changes nothing.
		ended["jodie"] = "shed"
	elif drew:
		ended["jodie"] = "canteen"
	else:
		ended["jodie"] = "posters"

	tonight = NightOne.wording_chosen(picks, "recipe")
	if tonight == "invite":
		ended["irene"] = "invited"
	elif tonight == "method":
		ended["irene"] = "second_plate"
	elif NightOne.wording_chosen(before, "recipe") == "":
		ended["irene"] = "unplugged"
	else:
		ended["irene"] = "hung_up"

	tonight = NightOne.wording_chosen(picks, "box41")
	var she_wrote: bool = NightOne.wording_chosen(before, "box41") == "true"
	if tonight == "open":
		ended["box41"] = "yes" if she_wrote else "company"
	elif tonight == "careful":
		ended["box41"] = "polite" if she_wrote else "no_replies"
	else:
		ended["box41"] = "lapsed" if she_wrote else "silent"
	return ended


## What happened after night 2: one line each for Jodie, Irene and Box 41.
static func morning(picks: Array, drew: bool, before: Array, drew_before: bool) -> Array[String]:
	var ended: Dictionary = outcomes(picks, drew, before, drew_before)
	var news: Array[String] = []
	for person: String in PEOPLE:
		var lines: Dictionary = NEWS[person]
		news.append(lines.get(ended[person], "NO NEWS WRITTEN FOR %s: %s" % [person, ended[person]]))
	return news


## Where the three stand with the night desk after night 2.
static func standings(picks: Array, drew: bool, before: Array, drew_before: bool) -> Dictionary:
	var ended: Dictionary = outcomes(picks, drew, before, drew_before)
	var result: Dictionary = {}
	for person: String in PEOPLE:
		var table: Dictionary = STANDING[person]
		result[person] = table.get(ended[person], "NO STANDING FOR %s: %s" % [person, ended[person]])
	return result


## True if Pickle came home after night 1 and Jodie's thank you ran on night 2.
static func driver_thanked(picks: Array, drew: bool, before: Array, drew_before: bool) -> bool:
	return outcomes(picks, drew, before, drew_before)["jodie"] == "thanked"


## True if Joyce has written to Box 41 by the end of night 2. Night 3 reads this
## instead of night 2's picks.
static func joyce_wrote(picks: Array, drew: bool, before: Array, drew_before: bool) -> bool:
	return outcomes(picks, drew, before, drew_before)["box41"] in ["yes", "company", "polite", "lapsed"]


# The shape every night shares. `state` is GameState. Night 2 alone reads night 1's
# picks, which GameState keeps for it.

static func desk(state: Node) -> Array[Dictionary]:
	return faxes(state.first_picks, state.first_drew)


static func prompt(picks: Array) -> String:
	return NightOne.picture_prompt(picks)


static func news(picks: Array, drew: bool, state: Node) -> Array[String]:
	return morning(picks, drew, state.first_picks, state.first_drew)


static func settle(picks: Array, drew: bool, state: Node) -> void:
	var before: Array = state.first_picks
	var drew_before: bool = state.first_drew
	state.standing = standings(picks, drew, before, drew_before)
	state.flags["driver_thanked"] = driver_thanked(picks, drew, before, drew_before)
	state.flags["joyce_wrote"] = joyce_wrote(picks, drew, before, drew_before)


static func cue(_picks: Array, _drew: bool, _state: Node) -> String:
	return ""
