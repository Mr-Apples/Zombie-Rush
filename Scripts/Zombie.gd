class_name Zombie extends CharacterBody2D

signal gold_broke

@onready
var player: Node2D = get_tree().get_first_node_in_group("player")
@onready
var nav_agent_with_bricks = $NavAgentWithBricks
@onready
var timer = $Timer
@onready
var health_bar = $HealthBar
var health: int = 10:
	set(value):
		if value > 0 and value <= max_health:
			health = value
			var value_scaled_to_max_of_ten = round(value * (10.0/max_health))
			
			for i in range(1, 11):
				if i == value_scaled_to_max_of_ten:
					health_bar.play("%dhp" % i)
		elif value <= 0:
			health = 0
			health_bar.play("0hp")
var type: ZOMBIE_TYPE = ZOMBIE_TYPE.NORMAL
var max_health: int = 10

enum ZOMBIE_TYPE {
	BREAKER,
	FAST,
	NORMAL,
	GOLDEN
}

func _init():
	Global.remaining_zombies += 1

func _ready():
	health = 10
	
	nav_setup.call_deferred()
	
	timer.start()
	
	if type == ZOMBIE_TYPE.NORMAL:
		$Body/ZombieSprite.play("Normal")
		max_health = 10
	elif type == ZOMBIE_TYPE.FAST:
		$Body/ZombieSprite.play("Fast")
		max_health = 15
	elif type == ZOMBIE_TYPE.BREAKER:
		$Body/ZombieSprite.play("Breaker")
		max_health = 6
	else:
		$Body/ZombieSprite.play("Golden")
		max_health = 0.1
	health = max_health

func nav_setup():
	await get_tree().physics_frame
	
	nav_agent_with_bricks.target_position = player.position

func _process(_delta):
	if health == 0:
		Global.score += 1
		Global.remaining_zombies -= 1
		if type == ZOMBIE_TYPE.GOLDEN:
			pass
		self.queue_free()
	try_punch()

func _physics_process(_delta):
	var next_agent_path_pos = get_next_agent_pos()
	
	# Set velocity
	var direction = self.position.direction_to(next_agent_path_pos)
	var speed: int
	
	if type == ZOMBIE_TYPE.NORMAL:
		speed = 50
	elif type == ZOMBIE_TYPE.FAST:
		speed = 100
	elif type == ZOMBIE_TYPE.BREAKER:
		speed = 25
	else:
		speed = 100
	
	velocity = direction * speed
	
	# Look at player
	$Body.look_at(next_agent_path_pos)
	
	# Move
	move_and_slide()

func get_next_agent_pos() -> Vector2:
	nav_agent_with_bricks.target_position = player.position
	
	return nav_agent_with_bricks.get_next_path_position()

func try_punch():
	var touched_bodies: Array[Node2D] = $Body/PunchHitbox.get_overlapping_bodies()
	var punched = false
	for node in touched_bodies:
		if node.is_in_group("player") or node.is_in_group("brick"):
			if timer.is_stopped():
				if self.type == ZOMBIE_TYPE.NORMAL:
					node.health = node.health - 0.5
				elif self.type == ZOMBIE_TYPE.FAST:
					node.health = node.health - 0.25
				elif self.type == ZOMBIE_TYPE.BREAKER:
					node.health = node.health - 2
				else:
					gold_broke.emit()
					self.queue_free()
				
				punched = true

	if punched == true:
		timer.start()
