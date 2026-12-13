extends Node

const SAVE_PATH := "user://main_progress.cfg"

var unlocked_level: int = 0

func _ready() -> void:
	_load_progress()

func unlock_up_to(level_index: int) -> void:
	if level_index > unlocked_level:
		unlocked_level = level_index
		_save_progress()

func complete_level(completed_index: int) -> void:
	unlock_up_to(completed_index + 1)

func _save_progress() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("progress", "unlocked_level", unlocked_level)
	cfg.save(SAVE_PATH)

func _load_progress() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) == OK:
		unlocked_level = int(cfg.get_value("progress", "unlocked_level", 0))
