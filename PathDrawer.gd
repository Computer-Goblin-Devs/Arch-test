@tool
extends Node3D

@export
var polygon: Array[Node3D]

@export
var color: Color = Color.RED


func _process(_delta: float) -> void:
	for i in range(polygon.size()):
		var curr : Node3D = polygon[i]
		var next : Node3D = polygon[((i + 1) % polygon.size())]
		DebugDraw3D.draw_line(curr.global_position, next.global_position, self.color)

