extends Node2D

# save player health
var player_health = 100

var player_position_world : Vector2 = Vector2.ZERO
var player_position_world_2 : Vector2 = Vector2.ZERO
var player_position_world_3 : Vector2 = Vector2.ZERO
var player_position_dungeon : Vector2 = Vector2.ZERO
var orenthal_first_time=true
var arrival_at_village = true
var player_coin_counter = 0
var collected_coins = [] 

var key = false
var gate = false

var chest_states = {}

func get_chest_opened(chest_id: int) -> bool:
	return chest_states.get(chest_id, false)

func set_chest_opened(chest_id: int, opened: bool) -> void:
	chest_states[chest_id] = opened

var dialogue = false

var enemy_states = {}  # Dictionary: enemy_id -> {position, health, dead}

var can_go = true
 
var current_scene_path = ""

# save file
var save_file_path = "user://savegame.save"

func save_game():
	var save_data = {
		"player_health": player_health,
		"player_position_world": player_position_world,
		"player_position_world_2": player_position_world_2,
		"player_position_world_3": player_position_world_2,
		"player_position_dungeon": player_position_dungeon,
		"player_coin_counter": player_coin_counter,
		"collected_coins": collected_coins,
		"key": key,
		"gate": gate,
		"chest_states": chest_states,
		"dialogue": dialogue,
		"enemy_states": enemy_states,
		"can_go": can_go,
		"current_scene_path": current_scene_path,
	}
	var file = FileAccess.open(save_file_path, FileAccess.WRITE)
	file.store_var(save_data)
	file.close()


func load_game():
	if not FileAccess.file_exists(save_file_path):
		print("No save file found.")
		return
	var file = FileAccess.open(save_file_path, FileAccess.READ)
	var save_data = file.get_var()
	file.close()

	# Restore values
	player_health = save_data.get("player_health", 100)
	player_position_world = save_data.get("player_position_world", Vector2.ZERO)
	player_position_world_2 = save_data.get("player_position_world_2", Vector2.ZERO)
	player_position_world_3 = save_data.get("player_position_world_3", Vector2.ZERO)
	player_position_dungeon = save_data.get("player_position_dungeon", Vector2.ZERO)
	player_coin_counter = save_data.get("player_coin_counter", 0)
	collected_coins = save_data.get("collected_coins", [])
	key = save_data.get("key", false)
	gate = save_data.get("gate", false)
	chest_states = save_data.get("chest_states", {})
	dialogue = save_data.get("dialogue", false)
	enemy_states = save_data.get("enemy_states", {})
	can_go = save_data.get("can_go", true)
	current_scene_path = save_data.get("current_scene_path", "res://scenes/world.tscn")

func clear_save():
	if FileAccess.file_exists(save_file_path):
		DirAccess.remove_absolute(save_file_path)

	# Reset all in-memory data
	player_health = 100
	player_position_world = Vector2.ZERO
	player_position_world_2 = Vector2.ZERO
	player_position_world_3 = Vector2.ZERO
	player_position_dungeon = Vector2.ZERO
	player_coin_counter = 0
	collected_coins = []
	key = false
	gate = false
	chest_states = {}
	dialogue = false
	enemy_states = {}
	can_go = true
	current_scene_path = "res://scenes/world.tscn"

func save_file_exists() -> bool:
	var save_path = "user://savegame.save"
	return FileAccess.file_exists(save_path)
