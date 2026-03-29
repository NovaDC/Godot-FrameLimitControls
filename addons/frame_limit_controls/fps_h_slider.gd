@tool
extends HSlider
class_name FPSHSlider


@export var uncapped_disables := false:
	get:
		return uncapped_disables
	set(_value):
		uncapped_disables = _value
		notify_property_list_changed()


func _validate_property(property:Dictionary) -> void:
	match (property.name):
		"value":
			property.usage |= PROPERTY_USAGE_READ_ONLY
			property.usage &= ~PROPERTY_USAGE_STORAGE
		"editable" when uncapped_disables:
			property.usage |= PROPERTY_USAGE_READ_ONLY


func _property_can_revert(property: StringName) -> bool:
	match (property):
		"min_value", "max_value", "step", "tick_count", "value", "allow_greater", "rounded":
			return true
		"editable" when uncapped_disables:
			return true
	return false


func _property_get_revert(property: StringName) -> Variant:
	match (property):
		"min_value":
			return 0.0
		"max_value":
			return 120.0
		"step":
			return 1.0
		"rounded":
			return true
		"tick_count":
			return 10
		"allow_greater":
			return true
		"value":
			return value
		"editable" when uncapped_disables:
			return editable
	return null


func _ready() -> void:
	update()


func _value_changed(new_value:float) -> void:
	Engine.max_fps = maxi(ceili(new_value), 0)
	set_value_no_signal(Engine.max_fps) # account for capping
	if uncapped_disables:
		editable = Engine.max_fps > 0


func update():
	set_value_no_signal(Engine.max_fps)
	if uncapped_disables:
		editable = Engine.max_fps > 0

func _process(_delta) -> void:
	if visible:
		# there is not way to get a signal for
		# the engine's max_fps changing
		# hooking ProjectSettings only works in editor
		update()
