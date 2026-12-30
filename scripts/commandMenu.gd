extends Node2D

signal action_selected(action_name: String)

@onready var attack_btn: Button = $selectable/Menu/HFlowContainer/AttackButton
@onready var skill_btn: Button = $selectable/Menu/HFlowContainer/MagicButton

func _ready() -> void:
	attack_btn.pressed.connect(func() -> void: action_selected.emit("attack"))
	skill_btn.pressed.connect(func() -> void: action_selected.emit("skill"))
	pass;

func _process(delta: float) -> void:
	pass
	
	
func its_selected():
	$selectable.visible = true;
	$selectable/Menu/HFlowContainer/AttackButton.grab_focus();
	pass;
	
func unselect():
	$selectable/Menu/HFlowContainer/AttackButton.release_focus();
	$selectable.visible = false;
	pass;
