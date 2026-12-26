extends Control

## Manual test harness for Book. Not part of the shipped component —
## placeholder story content to visually verify the layout in the editor.

@onready var _book: Book = $Book
@onready var _result_label: Label = $ResultLabel

const SAMPLE_TEXT := "The wind howls through the broken shutters of the old watchtower. Before you, a narrow stone stairway spirals down into darkness, while a heavy oak door creaks on its hinges to the east. Your torch flickers, casting long shadows across the cracked flagstones."

const SAMPLE_CHOICES: Array[String] = [
	"Descend the spiral stairway",
	"Push open the oak door",
	"Search the tower room first",
]


func _ready() -> void:
	_book.choice_selected.connect(_on_choice_selected)
	_book.set_page(SAMPLE_TEXT, SAMPLE_CHOICES)


func _on_choice_selected(index: int) -> void:
	_result_label.text = "Choice selected: %d (%s)" % [index, SAMPLE_CHOICES[index]]
