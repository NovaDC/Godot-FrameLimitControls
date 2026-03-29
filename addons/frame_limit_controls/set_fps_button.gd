@tool
extends Button
class_name SetMaxFPSButton


@export_range(0, 120, 2, "allow_greater","suffix:fps")
var value:int = 0:
	get:
		return value
	set(_value):
		_value = maxi(0, _value)
		var changed:bool = value != _value
		value = _value
		if changed:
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
