@tool
extends Node3D

@export
var point_a: Node3D

@export
var point_b: Node3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if (self.point_a == null || self.point_b == null):
		return
	var diff : Vector3 = self.point_b.global_position - self.point_a.global_position
	var distance: float = snappedf(diff.length() * 10, 0.01)
	DebugDraw3D.draw_line(self.point_a.global_position, self.point_b.global_position, Color.RED)
	var text_origin : Vector3 = ((self.point_a.global_position + self.point_b.global_position) / 2) + (Vector3.UP)
	DebugDraw3D.draw_text(text_origin, str(distance) + "m", 20)
	pass
