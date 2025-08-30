extends Label

func _process(_delta):
	self.text = "Wave: %d" % Global.wave_num
