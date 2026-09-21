@tool
class_name SpinBlurViewport
extends SubViewport

var parent_viewport: Viewport


func _ready() -> void:
	# So that the viewport's view does not lag a frame behind the reference camera
	process_priority = 1


func _process(delta: float) -> void:
	# HACK @sphynx-owner: using get_texture().get_size() as it's the only reliable
	# way to get a desired viewport size that should match the parent viewport.
	# There are multiple scenarios where embedded gameplay configuration or project
	# settings affect the final window's size in a way that does not match the actual
	# render target size. Things like the width and height overrides, stretch mode
	# of the embedded window, and so on.
	if Engine.is_editor_hint():
		size = EditorInterface.get_editor_viewport_3d().get_texture().get_size()
		
	else:
		size = parent_viewport.get_texture().get_size()
