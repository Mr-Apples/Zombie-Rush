extends Node2D

var zombie = preload("res://Scenes/Zombie.tscn")
@onready
var zombie_spawn_location = $ZombieSpawnPath/ZombieSpawnLocation
const STARTING_ZOMBIES = 5
var spawning: bool = false
@onready
var player = $Player
@onready
var full_screen_text = $CanvasLayer/DisplayTextContainer/DisplayText

func _ready():
	$CanvasLayer/PauseMenu.visible = false
	full_screen_text.text = "Survive the Zombies!"
	await get_tree().create_timer(2).timeout
	full_screen_text.text = "Wave 1!"
	await get_tree().create_timer(1).timeout
	full_screen_text.text = ""
	spawn_wave()

func show_wave_end_text():
	full_screen_text.text = "Wave Complete!"
	await get_tree().create_timer(2).timeout
	full_screen_text.text = "Walls Repaired!"
	repair_bricks()
	await get_tree().create_timer(1).timeout
	if Global.wave_num % 5 == 0:
		full_screen_text.text = "Health Restored!"
		await get_tree().create_timer(1).timeout
	full_screen_text.text = "Wave %d!" % (Global.wave_num + 1)
	await get_tree().create_timer(1).timeout
	
	for i in range(5, 0, -1):
		full_screen_text.text = str(i)
		await get_tree().create_timer(1).timeout
	full_screen_text.text = ""
	
	spawn_wave()

func _process(_delta):
	# Let the first wave get handled by the _ready() function:
	if Global.wave_num != 0:
		if Global.remaining_zombies == 0 and spawning == false:
			spawning = true
			show_wave_end_text()

func spawn_zombie():
	var new_zombie: Zombie = zombie.instantiate()
	
	zombie_spawn_location.progress_ratio = randf()
	
	new_zombie.position = zombie_spawn_location.position
	
	var type_num = randi_range(0, 2)
	match type_num:
		0:
			new_zombie.type = Zombie.ZOMBIE_TYPE.NORMAL
		1:
			new_zombie.type = Zombie.ZOMBIE_TYPE.FAST
		2:
			new_zombie.type = Zombie.ZOMBIE_TYPE.BREAKER
	
	if randi_range(0, 50) == 0:
		new_zombie.type = Zombie.ZOMBIE_TYPE.GOLDEN
	
	new_zombie.gold_broke.connect(player.get_powerup)
	
	self.add_child(new_zombie)

func repair_bricks():
	for brick: Brick in get_tree().get_nodes_in_group("brick"):
		brick.health = 10

func spawn_wave():
	if Global.wave_num % 5 == 0:
		get_tree().get_first_node_in_group("player").health == 10
	
	Global.wave_num += 1
	
	for num in range(Global.wave_num * 5 + STARTING_ZOMBIES):
		spawn_zombie()
		await get_tree().create_timer(0.25).timeout
	
	spawning = false

func _on_quit_button_pressed():
	get_tree().quit()

func _on_main_menu_pressed():
	get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")

func _on_resume_pressed():
	get_tree().paused = false
	$CanvasLayer/PauseMenu.visible = false
