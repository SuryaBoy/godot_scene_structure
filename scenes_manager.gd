class_name SceneManager extends Node

@onready var loading_scene : PackedScene =  preload("res://loading_scene.tscn")

var game_display_name = "Rang"

var current_scene: Node = null
var loader = null
var next_scene_path := ""
var loading_instance: LoadingScene = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.scene = self
	change_scene_async("res://menu.tscn")
	#print("after admob initialize called")

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass

func change_scene_async(path: String):
	if current_scene:
		current_scene.queue_free()
	if loading_instance:
		loading_instance.queue_free()

	loading_instance = loading_scene.instantiate()
	add_child(loading_instance)
	await get_tree().process_frame  # Let loading scene initialize properly
	loading_instance.connect("scene_loaded", Callable(self, "_on_scene_loaded"))
	loading_instance.load(path)
	

func _on_scene_loaded(path: String):
	# Load the scene resource fully now (already loaded in background)
	var scene_res = ResourceLoader.load(path)
	current_scene = scene_res.instantiate()

	add_child(current_scene)

	if loading_instance:
		loading_instance.queue_free()
		loading_instance = null
