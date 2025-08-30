extends Node

var score: int = 0
var wave_num: int = 0
var remaining_zombies: int = 0

func reset_state():
	score = 0
	wave_num = 0
	remaining_zombies = 0

func start_repair_timer():
	can_repair = false
	await get_tree().create_timer(0.1).timeout
	can_repair = true

func _process(delta):
	for node in get_tree().get_nodes_in_group("brick"):
		if node.focused:
			repairing = true
			break
		
		repairing = false

var can_repair: bool = true
var repairing: bool = false
