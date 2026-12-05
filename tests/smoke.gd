extends SceneTree


func _initialize() -> void:
	var scene := load("res://main.tscn") as PackedScene
	if scene == null:
		push_error("The fixture's main scene could not be loaded")
		quit(1)
		return
	var root := scene.instantiate()
	var title := root.get_node_or_null("Title") as Label
	var valid := title != null and title.text == "Akros fixture"
	root.free()
	if not valid:
		push_error("The fixture's title did not load")
	quit(0 if valid else 1)
