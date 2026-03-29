@tool
class_name FPSVSlider
extends VSlider

## FPSVSlider
##
## A [VSlider] node that controls the fps cap as set in [member Engine.max_fps].[br]
## See [member Engine.max_fps] for more information on when
## this fps cap can apply.

## If set, this node's [member enabled] state will be set to match
## the value of [member Engine.max_fps] (or this slider) being larger than 0
## every [method update]
@export var uncapped_disables := false:
	get:
		return uncapped_disables
	set(_value):
		uncapped_disables = _value
		update()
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
	update()

## Updates the value of this node to match the value set in [member Engine.max_fps].
## This function is already called when a relevant change happens to this node,
## and each process frame, if possible.
func update() -> void:
	set_value_no_signal(Engine.max_fps) # account for limiting applied by the engine
	if uncapped_disables:
		editable = Engine.max_fps > 0

func _process(_delta) -> void:
	if visible:
		# There is no way to get a signal for
		# the engine's max fps changing.
		# hooking ProjectSettings only works in editor
		update()
