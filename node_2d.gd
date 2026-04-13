extends Node2D

var circles = []
var button

func _ready():
	randomize()
	#calling the button function
	create_button()
	
#this function creates the button
func create_button():
	button = Button.new()
	button.text = "Click Me"
	button.position = Vector2(20, 30)
	#here i am linking the the button with the function that responds to the button click
	button.pressed.connect(_on_button_pressed)
	add_child(button)
	
#this function controls what happens when you press the button 
func _on_button_pressed():

	#this is where i declare the number of circles that can spawn at one button click
	var num_circles = randi_range(1, 10)
	#here im getting the size of the screen 
	var viewport_size = get_viewport_rect().size


	for i in range(num_circles):
		var size = randi_range(20, 50)

		#im using the size of the screen to control the positioning of the faces spawn point
		var pos = Vector2(
			randi_range(size, viewport_size.x - size),
			randi_range(size + 82, viewport_size.y - size) #here i was playing around with the position of the face to avoid hitting the button
		)

		#here i am getting a number be
		var color_type = randi_range(0, 1)
		
		#so if the color type returns 0 then the color of the faces will be red
		#if the color type returns 1 then the color of the faces will be yellow 
		var color = Color.RED if color_type == 0 else Color.YELLOW

		#i am declaring parameter variables for the circles because each circle is random so its properties are gonna change
		var circle = {
			"pos": pos, #This is ths parametar for the circles positioning on the screen 
			"size": size, #this parametar for the size of the circle 
			"color": color #And this parametar for the color of the circle
		}
		circles.append(circle)

	queue_redraw()

#in the draw function i am drawing the faces
func _draw():
	
	for circle in circles:
		#im using the previosly declared paramerters to draw the functions
		draw_circle(circle["pos"], circle["size"], circle["color"])
