class_name NightThree
extends RefCounted
## Night 3, Saturday 17 December 1994. Each regular writes according to their standing.
## It reads only GameState's standings and flags, never what happened on night 2.
## The writing is from docs/STORY.md.

## What every night in Nights.TABLE has. See scripts/nights.gd.
const DATE: String = "SAT 17 DEC 23:56"
const HEADING: String = "SATURDAY 17 DECEMBER 1994"
const MORNING_TITLE: String = "THE THIRD MORNING"
const MORNING_NOTE: String = ""
const SLOTS: int = 2
const FOOTER_CHOICE: bool = false
const HANDOVER: String = "A week, and the fax hasn't cooled down. Same three. They've worked out there's somebody on the other end. I'd not have told them."
## Tonight the picture is Irene's.
const PICTURE: String = "irene"
const PICTURE_PROMPT: String = "DRAW IRENE'S DUMPLINGS IN THE BOX:"
const PEOPLE: Array[String] = ["jodie", "irene", "box41"]
const LADDER: Array[String] = ["quiet", "civil", "close"]

## What each person sends, by variant. A wording is [label, title, first line, second line].
const SENDS: Dictionary = {
	"jodie": {
		"close": {
			"from": "Fax from Jodie, age 9",
			"message": "Pickle is HOME and he is fine but people keep ringing. Nine people have rung about brown dogs. One was a cat. Mum says please can you tell the telly to stop.",
			"plain": ["Call off the search", "FOUND: PICKLE", "Small brown dog, one white foot.", "Now home. No more calls, please."],
			"kind": ["Let Jodie say it", "PICKLE IS HOME AND HE IS FINE", "Thank you to the 9 who rang.", "The cat was not him. Love, Jodie."],
		},
		"civil": {
			"from": "Fax from Jodie, age 9",
			"message": "A lady saw my poster in the chip shop and Pickle was in her yard. So it was the posters. Mum says to say you tried. Can you say he is found? I did 14 posters and they are still up.",
			"plain": ["Call off the search", "FOUND: PICKLE", "Small brown dog, one white foot.", "Now home. No more calls, please."],
			"kind": ["Give the posters the credit", "PICKLE IS HOME", "Found by a poster in the chip shop.", "14 posters by Jodie, age 9."],
		},
		"quiet": {
			"from": "Letter from Jodie's mum",
			"message": "My daughter faxed you about a dog. He walked in on Wednesday, filthy, as if he'd been to the shops. I'm not complaining. She's stopped watching your pages and I thought someone should know why. If there's room, say he's found. Nobody was looking, but she'd like to think so.",
			"plain": ["Call off the search", "FOUND: PICKLE", "Small brown dog, one white foot.", "Now home. No more calls, please."],
			"kind": ["Say sorry", "TO EVERYONE WHO LOOKED FOR PICKLE", "He is home. Jodie says thank you.", "Sorry we were slow. The night desk."],
		},
	},
	"irene": {
		"close": {
			"from": "Answerphone: Irene, 3 a.m.",
			"message": "It's Irene. Her next door is called Pauline. Thirty years at the cannery and she eats out of tins. She wants the recipe herself now, but she's no scales. Never owned any. Can you do it in spoons?",
			"plain": ["Convert it properly", "DUMPLINGS WITHOUT SCALES", "4 heaped tbsp flour, 2 of suet.", "Pinch salt. Cold water to bind."],
			"kind": ["Send Pauline back to Irene", "DUMPLINGS FOR PAULINE", "No scales needed. Twice as much", "flour as suet. Ask Irene the rest."],
		},
		"civil": {
			"from": "Answerphone: Irene, 3 a.m.",
			"message": "It's Irene. There's a second plate going cold here most nights. I'm not asking you to do anything, you're a recipe page. But you've a notices page as well. I wouldn't know what to put.",
			"plain": ["A notice, as asked", "SPARE DUMPLINGS", "Home cooked. One plate most nights.", "Enquiries to this page."],
			"kind": ["Say what she means", "THERE IS A SECOND PLATE", "If your light is on at 3 a.m. too,", "you know which door to knock on."],
		},
		"quiet": {
			"from": "Answerphone: 3 a.m., no message",
			"message": "Eleven seconds of a kettle coming to the boil. Then the receiver goes down, quite gently.",
			"plain": ["Run the correction at last", "DUMPLINGS: A CORRECTION", "For 4 oz suet please read 3 oz.", "Our apologies for the delay."],
			"kind": ["Answer the kettle", "TO THE CALLER AT 3 A.M.", "You were right about the suet.", "Ring again. We will pick up."],
		},
	},
	"box41": {
		"close": {
			"from": "Letter: Box 41",
			"message": "We met this afternoon. I had three things ready to say and said none of them. She didn't seem to mind. She has asked what the 41 stands for. It was just the next box. She'd like a name. Could the page say something while I work up to it?",
			"plain": ["Keep his cover", "BOX 41", "Thank you for this afternoon.", "The same again next Saturday?"],
			"kind": ["Help him along", "BOX 41 TO HARBOUR STREET", "I had three things ready to say.", "The first was: I enjoyed today."],
		},
		"civil_wrote": {
			"from": "Letter: Box 41",
			"message": "There's a letter from Harbour Street on the mantelpiece and a reply in the drawer. Mine begins \"Dear Madam\". That can't be right for someone who does the crossword in pen. Could the page put it better than I can?",
			"plain": ["Dear Madam", "BOX 41 REPLIES", "Thank you for your kind letter.", "I hope this finds you well."],
			"kind": ["Send the tenth", "BOX 41 TO HARBOUR STREET", "I wrote back nine times.", "This is the one I am sending."],
		},
		"civil_none": {
			"from": "Letter: Box 41",
			"message": "No replies to the advert without the car either. I'm starting to think it wasn't the car. Run it once more before Christmas, as it is or as you see fit. You seem to have opinions.",
			"plain": ["As he would write it", "BOX 41", "Gent, 50s, non-driver,", "would welcome correspondence."],
			"kind": ["As he talks", "BOX 41", "Quiet man. Crossword done in pen.", "Stuck on 14 down. Are you?"],
		},
		"quiet": {
			"from": "Notices desk: slip for Box 41",
			"message": "BOX 41. No copy received this week. Box paid to 25 March. Maureen has written across it: \"Paid till spring and nothing to put in it. Your page, your call.\"",
			"plain": ["Run the old advert", "BOX 41", "Fun loving gent, 50s, own car,", "seeks lively lady."],
			"kind": ["Leave the light on", "BOX 41", "This box is still open.", "So are we, until the spring."],
		},
	},
}

## The morning's line for each way night 3 can end, by person, as "variant/treatment".
## Treatment is "left", "plain", "picture" (plain with a picture, Irene only) or "kind".
const NEWS: Dictionary = {
	"jodie": {
		"close/left": "The phone at Jodie's rang four more times about brown dogs. Her mum has taken it off the hook.",
		"close/plain": "The search for Pickle is officially off. He slept through the announcement.",
		"close/kind": "Jodie has videoed the page. The cat's owner rang to say no offence taken.",
		"civil/left": "Jodie's posters are still up. She says posters work and the telly is for the weather.",
		"civil/plain": "The search for Pickle is officially off. He slept through the announcement.",
		"civil/kind": "Thirteen posters came down by teatime. Jodie kept one and wrote 388 on the back.",
		"quiet/left": "Jodie's mum did not expect a reply, and did not get one.",
		"quiet/plain": "The search for Pickle is officially off. Nobody at Jodie's house was watching.",
		"quiet/kind": "Jodie's mum left the telly on page 388 at breakfast and said nothing. Jodie read it twice.",
	},
	"irene": {
		"close/left": "Pauline came round to ask what the telly had said. Irene told her from memory, and was short about it.",
		"close/plain": "Pauline measured it out in tablespoons and got it right. Irene says that proves nothing.",
		"close/picture": "Pauline copied your heaped spoon onto the back of an envelope. Irene says the picture was the only sensible thing on the page.",
		"close/kind": "Pauline asked Irene the rest. It took all afternoon and most of a pot of tea.",
		"civil/left": "The second plate went in the fridge with the others.",
		"civil/plain": "Two enquiries about the spare dumplings. Both wanted to know the price.",
		"civil/picture": "Someone at number 14 saw a plate of dumplings on the telly at 3 a.m. and came round in her coat to ask if they were real.",
		"civil/kind": "Number 14 had its light on. Pauline came round in her coat with a tin of peaches.",
		"quiet/left": "No call at 3 a.m. The tape was blank for the first time.",
		"quiet/plain": "The correction ran, a week late. At 3 a.m. the phone rang twice and stopped.",
		"quiet/picture": "At 3 a.m. the phone rang. \"Is that meant to be a dumpling?\" It is the first thing she has said to us in a week.",
		"quiet/kind": "The phone rang at 3 a.m. Someone picked up. \"Well,\" said Irene. \"About time.\"",
	},
	"box41": {
		"close/left": "Box 41 looked for his message until the page turned over. So did someone in Harbour Street.",
		"close/plain": "Harbour Street says yes to next Saturday. She still doesn't know what to call him.",
		"close/kind": "She rang the station to ask who writes Box 41's lines. Maureen said he does, mostly.",
		"civil_wrote/left": "The reply stayed in the drawer. That makes ten.",
		"civil_wrote/plain": "Harbour Street received a very correct message. She has answered it correctly.",
		"civil_wrote/kind": "A letter by first post: \"Nine? Send me the other eight.\"",
		"civil_none/left": "Box 41 did not run. He counts that as an opinion.",
		"civil_none/plain": "One reply for the non-driver, from a man selling a car.",
		"civil_none/kind": "A postcard from Harbour Street: \"14 down is OSTLER. I use a pen as well.\"",
		"quiet/left": "Box 41 stayed empty. Nobody reported it missing.",
		"quiet/plain": "The old advert ran. A lively lady replied. He has not collected the letter.",
		"quiet/kind": "A note for the night desk, unsigned: \"I saw the page. I'll think of something to put in it.\"",
	},
}

## How far each treatment moves a standing, up the ladder from quiet to close.
const MOVE: Dictionary = {"left": -1, "plain": 0, "picture": 1, "kind": 1}


## Which version of a person's message arrives. Only Box 41's civil message
## depends on anything but standing: whether Joyce has written yet.
static func variant(person: String, standing: Dictionary, flags: Dictionary) -> String:
	var where: String = standing.get(person, "civil")
	if person == "box41" and where == "civil":
		return "civil_wrote" if flags.get("joyce_wrote", false) else "civil_none"
	return where


## Tonight's three cards, built from the standings and flags going into night 3.
static func faxes(standing: Dictionary, flags: Dictionary) -> Array[Dictionary]:
	var cards: Array[Dictionary] = []
	for person: String in PEOPLE:
		var sent: Dictionary = SENDS[person][variant(person, standing, flags)]
		var wordings: Array[Dictionary] = []
		for id: String in ["plain", "kind"]:
			var w: Array = sent[id]
			wordings.append({"id": id, "label": w[0], "title": w[1], "lines": [w[2], w[3]]})
		cards.append({"id": person, "from": sent["from"], "message": sent["message"], "wordings": wordings})
	return cards


## The line above the picture box, or "" when Irene's story is not on the page.
static func picture_prompt(picks: Array) -> String:
	return PICTURE_PROMPT if NightOne.wording_chosen(picks, PICTURE) != "" else ""


## How night 3 ended for each person, as "variant/treatment". The morning's news and
## the new standings are both read from this.
static func outcomes(picks: Array, drew: bool, standing: Dictionary, flags: Dictionary) -> Dictionary:
	var ended: Dictionary = {}
	for person: String in PEOPLE:
		var wording: String = NightOne.wording_chosen(picks, person)
		var treatment: String = "left"
		if wording == "kind":
			treatment = "kind"
		elif wording == "plain":
			# A picture does what the kind wording does, for the person it belongs to.
			treatment = "picture" if drew and person == PICTURE else "plain"
		ended[person] = "%s/%s" % [variant(person, standing, flags), treatment]
	return ended


## What happened after night 3: one line each for Jodie, Irene and Box 41.
static func morning(picks: Array, drew: bool, standing: Dictionary, flags: Dictionary) -> Array[String]:
	var ended: Dictionary = outcomes(picks, drew, standing, flags)
	var news: Array[String] = []
	for person: String in PEOPLE:
		news.append(NEWS[person].get(ended[person], "NO NEWS WRITTEN FOR %s: %s" % [person, ended[person]]))
	return news


## Where the three stand after night 3. Kind wording, or a picture for its owner, moves
## someone up a step; plain keeps them where they were; leaving them out moves them down.
static func standings(picks: Array, drew: bool, standing: Dictionary, flags: Dictionary) -> Dictionary:
	var ended: Dictionary = outcomes(picks, drew, standing, flags)
	var result: Dictionary = {}
	for person: String in PEOPLE:
		var step: int = LADDER.find(standing.get(person, "civil")) + MOVE[ended[person].get_slice("/", 1)]
		result[person] = LADDER[clampi(step, 0, LADDER.size() - 1)]
	return result


## Irene rings the morning after if her story ran and she is not quiet afterwards.
static func irene_rings(picks: Array, drew: bool, standing: Dictionary, flags: Dictionary) -> bool:
	return NightOne.wording_chosen(picks, "irene") != "" and standings(picks, drew, standing, flags)["irene"] != "quiet"


# The shape every night shares. `state` is GameState.

static func desk(state: Node) -> Array[Dictionary]:
	return faxes(state.standing, state.flags)


static func prompt(picks: Array) -> String:
	return picture_prompt(picks)


static func news(picks: Array, drew: bool, state: Node) -> Array[String]:
	return morning(picks, drew, state.standing, state.flags)


## Keeps the standings from before tonight, for Irene's call.
static func settle(picks: Array, drew: bool, state: Node) -> void:
	var was: Dictionary = state.standing.duplicate()
	state.standing = standings(picks, drew, was, state.flags)
	state.before = was


static func cue(picks: Array, drew: bool, state: Node) -> String:
	return "irene_night_3" if irene_rings(picks, drew, state.standing, state.flags) else ""
