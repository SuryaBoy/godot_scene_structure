extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_btn_pressed() -> void:
	Global.scene.change_scene_async("res://level_1.tscn")

func _on_setting_btn_pressed() -> void:
	Global.scene.change_scene_async("res://settings.tscn")
