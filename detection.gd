extends MeshInstance3D
@onready var path_follow_3d: PathFollow3D = $".."


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	path_follow_3d.progress+=0.1


func _on_area_3d_area_entered(area: Area3D) -> void:
	print(area.name) # Replace with function body.


func body_entered(body: Node3D) -> void:
	print(body.name) # Replace with function body.
