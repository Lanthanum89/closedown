extends Node
## The story state. Dialogue only ever goes through these functions.

var flags: Dictionary = {}
## How each regular stands with the night desk: "close", "civil" or "quiet".
## Keys are "jodie", "irene" and "box41". It is set once night 2's morning is known.
var standing: Dictionary = {}


func ran(submission: String) -> bool:
	return flags.get(submission, false)


## Everyone starts out civil.
func standing_of(person: String) -> String:
	return standing.get(person, "civil")
