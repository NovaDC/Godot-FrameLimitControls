@tool
extends EditorPlugin

## The plugins name.
const PLUGIN_NAME := "Godot-FrameLimitControls"

const _ENSURE_SCRIPT_DOCS:Array[Script] = [
	preload("./fps_h_slider.gd"),
	preload("./fps_v_slider.gd"),
	preload("./set_fps_button.gd"),
]

# Every once ands a while the script docs simply refuse to update properly.
# This nudges the docs into a ensuring that the important scripts added by
# this addon are actually loaded.
func _ensure_script_docs():
	var edit := EditorInterface.get_script_editor()
	for scr in _ENSURE_SCRIPT_DOCS:
		edit.update_docs_from_script(scr)

func _get_plugin_name() -> String:
	return PLUGIN_NAME

func _enter_tree() -> void:
	_ensure_script_docs()

func _enable_plugin() -> void:
	_ensure_script_docs()
