class_name Brick extends StaticBody2D

signal state_changed

@onready
var health_bar = $AnimatedSprite2D
var focused: bool = false
var health: float = 10:
	set(value):
		if value > 0 and value <= 10.0:
			health = value
			self.set_collision_layer_value(1, true)
			health_bar.play("hp%d" % [round(value)])
		elif value <= 0:
			health = 0
			self.set_collision_layer_value(1, false)
			health_bar.play("hp0")

func _ready():
	self.health = 10
