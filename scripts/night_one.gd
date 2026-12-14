class_name NightOne
extends RefCounted
## Night 1: the writing and the consequences. All of it is placeholder text.

## The line above the picture box when Jodie's story is on the page.
const PICTURE_PROMPT: String = "DRAW PICKLE IN THE BOX:"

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


## The wording picked for a fax, or "" if it was left out.
static func wording_chosen(picks: Array, id: String) -> String:
	for choice: Array in picks:
		if choice[0] == id:
			return choice[1]
	return ""


## The line above the picture box, or "" when nobody on the page has a use for a picture.
## On nights 1 and 2 the picture is Jodie's.
static func picture_prompt(picks: Array) -> String:
	return PICTURE_PROMPT if wording_chosen(picks, "dog") != "" else ""


## Where Pickle stands after night 1: "home", "lead", "missing" or "ignored".
## A picture does the same job as Jodie's own words and no more. Either one finds a
## lead, and so does the top of the page. It takes both to bring him home.
static func dog_state(picks: Array, drew: bool) -> String:
	for i: int in picks.size():
		if picks[i][0] == "dog":
			var kind: bool = drew or picks[i][1] == "jodie"
			if kind and i == 0:
				return "home"
			return "lead" if kind or i == 0 else "missing"
	return "ignored"


## What happened overnight. `picks` is [[fax id, wording id], ...], top of the page first.
static func morning(picks: Array, drew: bool) -> Array[String]:
	var chosen: Dictionary = {}
	for choice: Array in picks:
		chosen[choice[0]] = choice[1]

	var news: Array[String] = []
	match dog_state(picks, drew):
		"ignored":
			news.append("Jodie watched every page until closedown, waiting for Pickle. He is still out.")
		"home":
			# With her own words on the page, a picture changes nothing.
			if chosen["dog"] == "jodie":
				news.append("A bus driver read Jodie's words at 1 a.m. and looked under the bench. Pickle is home.")
			else:
				news.append("A bus driver saw your picture at 1 a.m. and looked under the bench. Pickle is home.")
		"lead":
			news.append("Someone rang Jodie about a brown dog by the canal. She is going to look after school.")
		"missing":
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
