class_name EnterNameScreen
extends Control

@export
var name_text_edit: SingleLineEdit

@export
var left_hand: ComputerHand

@export
var right_hand: ComputerHand


var key_press_counter: int = 0


func _ready() -> void:
	name_text_edit.grab_focus()

	
func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_confirm"):
		print("Enter")
		
	if Input.is_action_just_pressed("any_left_button"):
		left_hand.animate()
	elif Input.is_action_just_pressed("any_right_button"):
		right_hand.animate()
