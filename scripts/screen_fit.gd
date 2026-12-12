extends Node
## Godot's integer scaling leaves borders on 16:10 screens, so pick the game size
## ourselves: the largest whole-number scale that fits, then fill the window with it.


func _ready() -> void:
	# Deferred: changing the game size during the resize itself leaves the picture
	# at the old size while clicks use the new one.
	get_window().size_changed.connect(_fit, CONNECT_DEFERRED)
	_fit.call_deferred()


func _fit() -> void:
	var window: Vector2i = get_window().size
	var times: int = maxi(1, mini(window.x / 640, window.y / 360))
	# Setting the size raises size_changed again, so only do it when it differs.
	if get_window().content_scale_size != window / times:
		get_window().content_scale_size = window / times
