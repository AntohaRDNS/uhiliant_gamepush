class_name Helpers
extends Node

# ------------------------------------------------------------------------------
# compare floats
static func compare_floats(value1: float, value2: float, threshold: float) -> bool:
	return abs(value1 - value2) <= threshold

# ------------------------------------------------------------------------------
# get all nested childrent of node with / whithout parent
static func get_all_children(parent, include_parent = false):
	var arr = _get_all_children(parent)
	if(!include_parent):
		arr.remove_at(0)
	return arr


# get all nested children of node
static func _get_all_children(parent, arr:=[]):
	arr.push_back(parent)
	for child in parent.get_children():
		arr = _get_all_children(child, arr)
	return arr


# ------------------------------------------------------------------------------
# get all nested children of node with specific type
static func get_all_children_of_type(parent: Node, type_name: String):
	var children_with_type = []
	for child in get_all_children(parent):	
		var child_script = child.get_script()
		if child_script != null:
			var child_script_name = child_script.get_global_name()
			if child_script_name == type_name:
				children_with_type.append(child)
	return children_with_type
