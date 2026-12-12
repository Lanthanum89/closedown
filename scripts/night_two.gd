class_name NightTwo
extends RefCounted
## Night 2: the same three people, answering what you did on night 1. Placeholder text.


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
				_option("plain", "A short thank you", "PICKLE IS HOME", "JODIE THANKS THE BUS DRIVER WHO", "FOUND HIM. GOOD BOY, PICKLE."),
				_option("jodie", "Print all of her joy", "TO THE BUS MAN WITH NO NAME", "YOU ARE THE BEST ONE ON THE BUSES.", "LOVE FROM JODIE AND PICKLE."),
			]}
	var messages: Dictionary = {
		"lead": "I looked by the canal and he was not there. A man said he saw him again. Please can Pickle go on the telly one more time?",
		"missing": "Nobody rang. Mum says he might not come back. Please can you put him on again. I can tell you he has one white foot.",
		"ignored": "I watched till the screen went funny and Pickle was not on. Did you get my fax? He has been out two nights now.",
	}
	return {"id": "dog", "from": "Fax from Jodie, age 9", "message": messages[state],
		"wordings": [
			_option("plain", "Stick to the facts", "STILL MISSING: PICKLE", "SMALL, BROWN, ONE WHITE FOOT.", "RING 41 7706 AT ANY HOUR."),
			_option("jodie", "Let Jodie ask", "PICKLE HAS BEEN OUT TWO NIGHTS", "HE HAS ONE WHITE FOOT. PLEASE LOOK", "IN YOUR SHED. RING JODIE 41 7706."),
		]}


static func _recipe(yesterday: String) -> Dictionary:
	var message: String = "You never ran my correction. I don't know why I ring. Forty years I made that for him. Still, somebody should get it right."
	if yesterday == "one":
		message = "I made it for one. It was all right. Better than all right. There's a woman next door who eats out of tins. How do I make it for two?"
	elif yesterday == "fix":
		message = "You fixed the suet. Good. I made it for four out of habit and there's three portions sat in my fridge looking at me."
	return {"id": "recipe", "from": "Answerphone: Irene, 3 a.m.", "message": message,
		"wordings": [
			_option("method", "Print the plain recipe", "DUMPLINGS, SERVES TWO", "4 OZ FLOUR, 2 OZ SUET, PINCH SALT.", "SIMMER 20 MINUTES. DO NOT PEEK."),
			_option("invite", "Add an invitation", "MADE TOO MANY DUMPLINGS?", "KNOCK NEXT DOOR. SOMEBODY THERE", "MAY BE EATING OUT OF A TIN."),
		]}


static func _box41(yesterday: String) -> Dictionary:
	var message: String = "You left me off. Perhaps that's a kindness. If there's room tonight, run it. If not, I shan't write again."
	if yesterday == "true":
		message = "Someone wrote. A woman who does the crossword. I have drafted nine replies. Can you print one so I can't take it back?"
	elif yesterday == "same":
		message = "No replies, as usual. I don't own a car, if I'm honest. I sold it in June. Could you take that bit out?"
	var options: Array[Dictionary] = [
		_option("careful", "Keep it careful", "BOX 41", "GENT, 50S, NO CAR AFTER ALL,", "STILL SEEKS LIVELY LADY."),
		_option("open", "Say it plainly", "BOX 41", "I SOLD THE CAR. I LIKE WALKING.", "WOULD YOU LIKE TO COME?"),
	]
	if yesterday == "true":
		options = [
			_option("careful", "A polite reply", "BOX 41 REPLIES", "THANK YOU FOR YOUR LETTER.", "I ENJOY CROSSWORDS ALSO."),
			_option("open", "A brave reply", "BOX 41 TO THE CROSSWORD LADY", "7 ACROSS HAS BEATEN ME ALL WEEK.", "TEA ON SATURDAY?"),
		]
	return {"id": "box41", "from": "Letter: Box 41", "message": message, "wordings": options}


## What happened after night 2. `before` and `drew_before` are night 1's choices.
static func morning(picks: Array, drew: bool, before: Array, drew_before: bool) -> Array[String]:
	var dog: String = NightOne.dog_state(before, drew_before)
	var recipe: String = NightOne.wording_chosen(before, "recipe")
	var box41: String = NightOne.wording_chosen(before, "box41")
	var news: Array[String] = []

	var tonight: String = NightOne.wording_chosen(picks, "dog")
	if dog == "home":
		if tonight == "":
			news.append("Jodie's thank you never aired. The bus driver does not know a girl slept well.")
		else:
			news.append("A driver on the number 6 taped your page to his cab window.")
	elif tonight == "":
		news.append("Jodie did not send another fax. Her mum rang to ask us to stop her hoping.")
	elif drew:
		news.append("Someone matched your drawing to a dog asleep in the depot canteen. Pickle is home.")
	elif tonight == "jodie":
		news.append("Three people checked their sheds. One found Pickle, cold and very pleased.")
	else:
		news.append("Two calls, neither of them Pickle. Jodie has started drawing posters.")

	tonight = NightOne.wording_chosen(picks, "recipe")
	if tonight == "invite":
		news.append("Irene knocked next door with a covered bowl. They talked until the milk float came.")
	elif tonight == "method":
		news.append("Irene cooked for two and then did not know who the second plate was for.")
	elif recipe == "":
		news.append("Two nights without a word from us. Irene has unplugged the answerphone.")
	else:
		news.append("Irene rang once, listened to the tape hiss and put the phone down.")

	tonight = NightOne.wording_chosen(picks, "box41")
	if tonight == "open" and box41 == "true":
		news.append("The answer to 7 across came by fax at 2 a.m., followed by the word 'Yes'.")
	elif tonight == "open":
		news.append("A reply for Box 41. 'I never wanted a car. I wanted the company.'")
	elif tonight == "careful" and box41 == "true":
		news.append("The crossword lady wrote back politely. They may stay polite for some time.")
	elif tonight == "careful":
		news.append("No replies. He says the car was the only interesting thing about him.")
	elif box41 == "true":
		news.append("His reply never ran. The crossword lady thinks he changed his mind.")
	else:
		news.append("Box 41 did not write again.")
	return news
