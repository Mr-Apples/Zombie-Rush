extends CharacterBody2D

@onready
var anim = $Body/Arms
@onready
var body = $Body
@onready
var shootpoint = $Body/Shootpoint
@onready
var health_bar = $HealthBar
@onready
var timer: Timer = $ShootTimer

const SPEED = 300.0
var bullet = preload("res://Scenes/Bullet.tscn")
var health: float = 10:
	set(value):
		if value >= 0 and value <= 11:
			health = value
			health_bar.play("%dhp" % [round(value)])
		if value == 0:
			Global.reset_state()
			get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")

func _ready():
	anim.play("pistol")
	health = 10

func _process(_delta):
	if Input.is_action_pressed("shoot") and timer.is_stopped() and not Global.repairing:
		timer.start()
		var direction_vector = Vector2.from_angle(body.rotation)
		shoot(direction_vector)

func shoot(direction: Vector2):
	var new_bullet: Bullet = bullet.instantiate()
	new_bullet.direction = direction
	new_bullet.global_position = shootpoint.global_position
	new_bullet.z_index = 0
	new_bullet.bullet_type = new_bullet.BULLET_TYPE.BULLET_PISTOL
	get_tree().get_first_node_in_group("main_node").add_child(new_bullet)

func _physics_process(_delta):
	var x_direction = Input.get_axis("Left", "Right")
	if x_direction:
		velocity.x = x_direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	var y_direction = Input.get_axis("Up", "Down")
	if y_direction:
		velocity.y = y_direction * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()
	
	# Look toward the mouse
	body.look_at(get_global_mouse_position())

func get_powerup():
	pass
