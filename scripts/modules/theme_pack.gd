@tool
extends Resource

@export var id: String
@export var title: String
@export var author: String
@export var version := "1.0"
@export var api := 1
@export var skin: BookTheme
@export var colors: Dictionary = {}
@export var defaults: Dictionary = {}
@export var allow_paper := false
