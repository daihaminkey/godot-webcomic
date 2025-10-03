class_name ComputerHand
extends Control

var tween: Tween
var initial_position: Vector2

var is_down: bool = false

func _ready() -> void:
	initial_position = position


func animate() -> void:
	if tween:
		tween.kill()
		
	tween = create_tween()
	
	if not is_down:
		tween.tween_property(self, "position", initial_position + Vector2(0, 35), 0.1).finished.connect(_on_hand_down)
		tween.tween_property(self, "position", initial_position, 0.1).finished.connect(_on_hand_up)
	else:
		tween.tween_property(self, "position", initial_position, 0.1).finished.connect(_on_hand_up)
		tween.tween_property(self, "position", initial_position + Vector2(0, 35), 0.1).finished.connect(_on_hand_down)
	
func _on_hand_down() -> void:
	is_down = true;

func _on_hand_up() -> void:
	is_down = false;