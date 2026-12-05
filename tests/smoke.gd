extends SceneTree


func _initialize() -> void:
	var scene := load("res://main.tscn") as PackedScene
	if scene == null:
		push_error("The fixture's main scene could not be loaded")
		quit(1)
		return
	var root := scene.instantiate()
	var title := root.get_node_or_null("Title") as Label
	var checks := {
		"test-default-scene": ProjectSettings.get_setting("application/run/main_scene") == "res://main.tscn",
		"test-project-name": ProjectSettings.get_setting("application/config/name") == "Akros Fixture",
		"test-renderer": ProjectSettings.get_setting("rendering/renderer/rendering_method") == "gl_compatibility",
		"test-root-name": root.name == &"Fixture",
		"test-root-type": root is Node2D,
		"test-title": title != null and title.text == "Akros fixture",
		"test-title-parent": title != null and title.get_parent() == root,
		"test-title-visible": title != null and title.visible,
	}
	var requested := OS.get_cmdline_user_args()
	if requested.is_empty():
		for suite in checks:
			requested.append(suite)
	var valid := true
	for suite in requested:
		if not checks.get(suite, false):
			push_error("Godot fixture check failed: %s" % suite)
			valid = false
	root.free()
	quit(0 if valid else 1)
