extends VBoxContainer

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("Pause"):
		self.visible = !self.visible
		get_tree().paused = !get_tree().paused
