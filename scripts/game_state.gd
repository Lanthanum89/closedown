extends Node
## The story state. Dialogue only ever goes through these functions.

var flags: Dictionary = {}
var warmth: Dictionary = {}


func ran(submission: String) -> bool:
	return flags.get(submission, false)


func add_warmth(character: String, amount: int) -> void:
	warmth[character] = clampi(int(warmth.get(character, 0)) + amount, 0, 5)
