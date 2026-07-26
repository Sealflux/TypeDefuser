extends Node2D

var time_left = 10.0
var words_typed = 0
var current_word = ""
var typed_text = ""

var word_list = [
	"bomb", "time", "tick", "blast", "fuse",
	"rush", "panic", "wire", "red", "cut",
	"defuse", "explode", "danger", "quick", "last",
	"second", "final", "count", "down", "zero",
	"detonate", "spark", "smoke", "alarm", "fail",
	"ten", "nine", "eight", "seven", "six",
	"five", "four", "three", "two", "one",
	"boom", "run", "save", "stop", "code"
]

func _ready():
	pick_new_word()
	$TextInput.grab_focus()

func _process(delta):
	time_left -= delta
	$TimerLabel.text = str(ceil(time_left))
	
	if time_left <= 3:
		$TimerLabel.add_theme_color_override("font_color", Color.RED)
		$BombIcon.position.x = 580 + randf_range(-5, 5)
	else:
		$TimerLabel.add_theme_color_override("font_color", Color.WHITE)
		$BombIcon.position.x = 580
	
	if time_left <= 0:
		get_tree().reload_current_scene()

func pick_new_word():
	current_word = word_list[randi() % word_list.size()]
	$WordLabel.text = current_word
	$TextInput.text = ""

func _on_text_input_text_changed():
	typed_text = $TextInput.text
	
	if typed_text == current_word:
		time_left += 2.0
		words_typed += 1
		$ScoreLabel.text = "Words: " + str(words_typed)
		pick_new_word()
