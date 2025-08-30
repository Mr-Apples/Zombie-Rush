class_name Bullet extends Area2D

var direction: Vector2
var speed: int = 150
var bullet_type: BULLET_TYPE

enum BULLET_TYPE {
	BULLET_SHOTGUN,
	BULLET_PISTOL,
	BULLET_RIFLE
}

func _ready():
	rotation = direction.angle()

func _physics_process(delta):
	self.position += direction * speed * delta


func _on_collision(body):
	if body  == get_tree().get_first_node_in_group("tilemap"):
		self.queue_free()
	elif body.is_in_group("zombie"):
		if bullet_type == BULLET_TYPE.BULLET_PISTOL:
			body.health = body.health - 5
		elif bullet_type == BULLET_TYPE.BULLET_SHOTGUN:
			body.health = body.health - 3
		elif bullet_type == BULLET_TYPE.BULLET_RIFLE:
			body.health = body.health - 10
		self.queue_free()
