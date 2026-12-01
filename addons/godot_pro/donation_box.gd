@tool
extends Popup


func setup() -> void:
	var base := EditorInterface.get_base_control()
	var background := base.get_theme_stylebox("Background", "EditorStyles")
	%Panel.add_theme_stylebox_override("panel", background)
	%Donate.pressed.connect(func() -> void:
		OS.shell_open("https://fund.godotengine.org/")
	)
	%DisableText.meta_clicked.connect(func(meta: Variant) -> void:
		EditorInterface.set_plugin_enabled.call_deferred("godot_pro", false)
	)
