extends Node
## The story state. Dialogue only ever goes through these functions.
## The whole run lives here and is saved after each morning, so it survives the app
## being closed.

enum Loaded { OK, NONE, BROKEN }

## Raise this when the save's shape changes, and teach load_run() the old one.
const SAVE_VERSION: int = 1

## Where the run is saved. The tests point this somewhere else.
var save_path: String = "user://closedown.save"

var flags: Dictionary = {}
## How each regular stands with the night desk: "close", "civil" or "quiet".
## Keys are "jodie", "irene" and "box41". It is set once night 2's morning is known.
var standing: Dictionary = {}
## The standings as they were before the latest night, so a call the morning after
## can answer how someone stood when they wrote in.
var before: Dictionary = {}
## The next night to play, counting from 1.
var night: int = 1
## Night 1's picks and whether a picture went out. Night 2 reads both.
var first_picks: Array = []
var first_drew: bool = false
## Every page that went to air, in order, as TeletextView.aired() gives them.
var pages: Array = []


func ran(submission: String) -> bool:
	return flags.get(submission, false)


## Everyone starts out civil.
func standing_of(person: String) -> String:
	return standing.get(person, "civil")


## How someone stood before the latest night.
func was(person: String) -> String:
	return before.get(person, "civil")


## Forgets the run in memory. The save on disk is left alone until the next save.
func reset() -> void:
	flags = {}
	standing = {}
	before = {}
	night = 1
	first_picks = []
	first_drew = false
	pages = []


func save() -> bool:
	var file := FileAccess.open(save_path, FileAccess.WRITE)
	if file == null:
		push_error("Could not save the run to %s: %s" % [save_path, error_string(FileAccess.get_open_error())])
		return false
	file.store_string(JSON.stringify({
		"version": SAVE_VERSION,
		"night": night,
		"first_picks": first_picks,
		"first_drew": first_drew,
		"standing": standing,
		"before": before,
		"flags": flags,
		"pages": pages,
	}, "\t"))
	return true


func has_save() -> bool:
	return FileAccess.file_exists(save_path)


func delete_save() -> void:
	if has_save():
		DirAccess.remove_absolute(save_path)


## Reads the saved run into memory. On BROKEN nothing in memory changes.
func load_run() -> Loaded:
	if not has_save():
		return Loaded.NONE
	var json := JSON.new()
	if json.parse(FileAccess.get_file_as_string(save_path)) != OK:
		return Loaded.BROKEN
	var data: Variant = json.data
	if not data is Dictionary or data.get("version") != float(SAVE_VERSION):
		return Loaded.BROKEN
	var types: Dictionary = {
		"night": TYPE_FLOAT, "first_picks": TYPE_ARRAY, "first_drew": TYPE_BOOL,
		"standing": TYPE_DICTIONARY, "before": TYPE_DICTIONARY, "flags": TYPE_DICTIONARY,
		"pages": TYPE_ARRAY,
	}
	for key: String in types:
		if typeof(data.get(key)) != types[key]:
			return Loaded.BROKEN
	if data["night"] < 1:
		return Loaded.BROKEN
	for page: Variant in data["pages"]:
		if not page is Dictionary or typeof(page.get("night")) != TYPE_FLOAT:
			return Loaded.BROKEN
		# JSON keeps every number as a float.
		page["night"] = int(page["night"])
	night = int(data["night"])
	first_picks = data["first_picks"]
	first_drew = data["first_drew"]
	standing = data["standing"]
	before = data["before"]
	flags = data["flags"]
	pages = data["pages"]
	return Loaded.OK
