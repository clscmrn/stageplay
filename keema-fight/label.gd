extends Label
var can_click = true
var click_cooldown = 5.0
var last_index = 0
var intuition := [
"The power of our hearts will always be with us." ,
"Anything is possible." ,
"Just a little more." ,
"CAN YOU PAY ATTENTION?" ,
"With our hearts as one." ,
"Focus." ,
"Stay strong." ,
"This one looks pretty weak." , 
"Where is your drive?" , 
"You're so bland." ,
"You're so exuberant!"

]

func _ready() -> void:
	randomize()
	
func intListener():
	if Input.is_action_just_pressed("intuChanger"):
		print(intuition)
		var index = randi() % intuition.size()
		
		while index == last_index and intuition.size() > 0:
			index = randi() % intuition.size()
		
		last_index = index
		print(index)
		%Label.text = intuition[index]
		%IntiuitionSfx.play()
		can_click = false
		click_cooldown = 5.0
		
func _process(delta: float) -> void:
	intListener()
	
	if not can_click:
		click_cooldown -= delta
		if click_cooldown <= 0:
			can_click = true	
	
	


	
