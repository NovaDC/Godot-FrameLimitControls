@tool
class_name SetMaxFPSButton
extends Button

## SetMaxFPSButton
##
## A [Button] node that sets the fps cap in [member Engine.max_fps] when pressed.[br]
## See [member Engine.max_fps] for more information on when
## this fps cap can apply.[br]
## Note that this button does not support a toggle mode.

## The value to set [member Engine.max_fps] to when this button is pressed.
@export_range(0, 120, 2, "allow_greater","suffix:fps")
var value:int = 0:
	get:
		return value
	set(_value):
		value = maxi(0, _value)
		notify_property_list_changed()

func _property_can_revert(property: StringName) -> bool:
	match (property):
		"text":
			return true
	return false

func _property_get_revert(property: StringName) -> Variant:
	match (property):
		"text":
			if value == 0:
				return "Unlimited Max FPS"
			return str(value) + " Max FPS"
	return null

func _get_configuration_warnings() -> PackedStringArray:
	var warn := PackedStringArray()
	if toggle_mode:
		warn.append("Toggle mode is not applicable to setting max FPS values")
	return warn

func _pressed() -> void:
	Engine.max_fps = value
