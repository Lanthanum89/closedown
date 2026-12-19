class_name Nights
extends RefCounted
## Every night that is built, by number. night.gd looks the night up here instead of
## branching on it.
##
## Each night script has the same small shape:
##   DATE           the date and time on the page's top line
##   HEADING        the title of Maureen's handover screen, "" for none
##   HANDOVER       what Maureen says before the desk, "" for no handover screen
##   MORNING_TITLE  the heading of the morning screen
##   MORNING_NOTE   a line from Maureen under the morning's news, "" for none
##   SLOTS          how many stories fit on tonight's page
##   PICTURE        the id of the fax whose person has a use for a picture
##   FOOTER_CHOICE  whether the player chooses the footer (not built yet)
##   desk(state)                 tonight's faxes
##   prompt(picks)               the line above the picture box, "" for none
##   news(picks, drew, state)    the morning: one line for each person
##   settle(picks, drew, state)  writes tonight's standings and flags into GameState
##   cue(picks, drew, state)     the dialogue cue for a call the morning after, "" for none
## `state` is GameState. news() and cue() read it as it was before settle().

const TABLE: Dictionary = {
	1: preload("res://scripts/night_one.gd"),
	2: preload("res://scripts/night_two.gd"),
	3: preload("res://scripts/night_three.gd"),
}


static func has(night: int) -> bool:
	return TABLE.has(night)


static func of(night: int) -> GDScript:
	return TABLE[night]


## The last night that is built.
static func last() -> int:
	return TABLE.keys().max()
