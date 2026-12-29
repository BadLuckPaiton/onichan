extends CanvasLayer

enum BattleState { PLAYER_MENU, SELECTING_ENEMY, EXECUTING_ACTION, ENEMY_TURN }
var current_state = BattleState.PLAYER_MENU
var selected_action: String = ""


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Menu/Character1/Attack.grab_focus();
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_attack_pressed() -> void:
	selected_action = "attack"
	$ActionMenu.hide()
	current_state = BattleState.SELECTING_ENEMY


func _on_default_enemy_selected_enemy() -> void:
	pass # Replace with function body.
