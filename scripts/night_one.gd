class_name NightOne
extends RefCounted
## Night 1: the writing and the consequences. All of it is placeholder text.

const FAXES: Array[Dictionary] = [
	{
		"id": "dog",
		"from": "Fax from Jodie, age 9",
		"message": "PLEASE can you put my dog on the telly. He is called Pickle. He is small and brown and he is scared of buses. He went by the bus depot.",
		"wordings": [
			{"id": "short", "label": "Keep it to the facts", "title": "LOST DOG", "lines": ["SMALL, BROWN, ANSWERS TO PICKLE.", "SEEN AT BUS DEPOT. RING 41 7706."]},
			{"id": "jodie", "label": "Use Jodie's own words", "title": "HAVE YOU SEEN PICKLE?", "lines": ["HE IS SMALL AND SCARED OF BUSES.", "PLEASE RING JODIE ON 41 7706."]},
		],
	},
	{
		"id": "recipe",
		"from": "Answerphone: Irene, 3 a.m.",
		"message": "Your dumpling recipe is wrong, it wants less suet. And it says serves four. Who has four at the table? Some of us haven't.",
		"wordings": [
			{"id": "fix", "label": "Just fix the suet", "title": "DUMPLINGS: A CORRECTION", "lines": ["FOR 4 OZ SUET PLEASE READ 3 OZ.", "OUR APOLOGIES. SERVES FOUR."]},
			{"id": "one", "label": "Rewrite it for one", "title": "DUMPLINGS FOR ONE", "lines": ["2 OZ FLOUR, 1 OZ SUET, PINCH SALT.", "BECAUSE SOME SUPPERS ARE FOR ONE."]},
		],
	},
	{
		"id": "box41",
		"from": "Letter: Box 41, lonely hearts",
		"message": "Same advert as last month, please. 'Fun loving gent, 50s, own car, seeks lively lady.' I don't suppose anyone reads these.",
		"wordings": [
			{"id": "same", "label": "Print it as he sent it", "title": "BOX 41", "lines": ["FUN LOVING GENT, 50S, OWN CAR,", "SEEKS LIVELY LADY."]},
			{"id": "true", "label": "Make it sound like him", "title": "BOX 41", "lines": ["QUIET MAN, 50S. GOOD AT CROSSWORDS.", "WOULD LIKE SOMEONE TO TELL."]},
		],
	},
]


static func fax(id: String) -> Dictionary:
	for item: Dictionary in FAXES:
		if item["id"] == id:
			return item
	return {}


static func wording(id: String, wording_id: String) -> Dictionary:
	for item: Dictionary in fax(id)["wordings"]:
		if item["id"] == wording_id:
			return item
	return {}


## What happened overnight. `picks` is [[fax id, wording id], ...], top of the page first.
static func morning(picks: Array, drew: bool) -> Array[String]:
	var chosen: Dictionary = {}
	var slot: Dictionary = {}
	for i: int in picks.size():
		chosen[picks[i][0]] = picks[i][1]
		slot[picks[i][0]] = i

	var news: Array[String] = []
	if not chosen.has("dog"):
		news.append("Jodie watched every page until closedown, waiting for Pickle. He is still out.")
	elif drew:
		news.append("A bus driver saw your picture at 1 a.m. and looked under the bench. Pickle is home.")
	elif slot["dog"] == 0 or chosen["dog"] == "jodie":
		news.append("Someone rang Jodie about a brown dog by the canal. She is going to look after school.")
	else:
		news.append("Nobody rang about Pickle. A notice with no picture is easy to miss.")

	if not chosen.has("recipe"):
		news.append("Irene sat up for her correction. It never came.")
	elif chosen["recipe"] == "one":
		news.append("Irene made the dumplings. There was no waste, and she noticed that.")
	else:
		news.append("The suet is right now. It still serves four.")

	if not chosen.has("box41"):
		news.append("Box 41 checked page 390, then turned the television off early.")
	elif chosen["box41"] == "true":
		news.append("A woman in Harbour Street wrote down 'Box 41'. She likes crosswords too.")
	else:
		news.append("No replies for Box 41. He says he expected that.")
	return news
