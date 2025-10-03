class_name SingleLineEdit
extends TextEdit



@export
var max_length: int = 15

var caret_position: int = 0
var last_valid_input: String = ""

func _ready() -> void:
	self.text_changed.connect(_on_text_changed)
	self.caret_changed.connect(_on_caret_chaged)
	
	

func _on_text_changed() -> void:
	
	if self.text.contains('\t') or self.text.contains('\n'):
		self.text = self.text.replace('\t', '').replace('\n', '')
		self.set_caret_column(caret_position)
		
	if self.text.length() > max_length:
		self.text = last_valid_input
		self.set_caret_column(last_valid_input.length())
	else:
		last_valid_input = self.text
		
	
	
func _on_caret_chaged() -> void:
	caret_position = self.get_caret_column()