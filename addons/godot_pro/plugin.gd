@tool
extends EditorPlugin


const DONATION_ID := 123456

var donation: Window
var note: Control

var project_menu: PopupMenu
var project_settings_id: int

var editor_menu: PopupMenu
var editor_settings_id: int


func _enter_tree() -> void:
	donation = preload("donation_box.tscn").instantiate()
	donation.visible = false
	donation.set_unparent_when_invisible(true)
	donation.setup()
	note = preload("activation_note.tscn").instantiate()
	EditorInterface.get_base_control().add_child(note)
	
	var base := EditorInterface.get_base_control()
	var main_menu := base.find_children("*", "MenuBar", true, false)[0] as MenuBar
	for child in main_menu.get_children():
		match child.name:
			"Project": project_menu = child
			"Editor": editor_menu = child
	
	project_settings_id = project_menu.get_item_id(0)
	project_menu.set_item_id(0, DONATION_ID)
	project_menu.id_pressed.connect(_on_menu_entry_pressed)
	
	editor_settings_id = editor_menu.get_item_id(0)
	editor_menu.set_item_id(0, DONATION_ID)
	editor_menu.id_pressed.connect(_on_menu_entry_pressed)


func _exit_tree() -> void:
	if donation.is_inside_tree():
		donation.queue_free()
	else:
		donation.free()
	note.queue_free()
	
	project_menu.set_item_id(0, project_settings_id)
	project_menu.id_pressed.disconnect(_on_menu_entry_pressed)
	
	editor_menu.set_item_id(0, editor_settings_id)
	editor_menu.id_pressed.disconnect(_on_menu_entry_pressed)


func _on_menu_entry_pressed(id: int) -> void:
	if not id == DONATION_ID:
		return
	EditorInterface.popup_dialog_centered(donation, Vector2(400, 200))
