extends Label

func _process(_delta):
	self.text = "Remaining zombies: %d " % Global.remaining_zombies
