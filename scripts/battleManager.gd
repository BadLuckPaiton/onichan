extends Node
enum  player_turn_state {select_character,select_action,select_magic,select_enemy}

var playable_Character:Array[Node];
var current_selected_character:Node;
var current_item:int=0;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	playable_Character = get_tree().get_nodes_in_group("Character");
	selectCharacter(playable_Character[current_item]);
	
	for player in playable_Character:
		player.action_selected.connect(_on_player_action_selected.bind(player))
	pass # Replace with function body.

func print_direct_children(target_node: Node) -> void:
	for child in target_node.get_children():
		print(child.name)

func _on_player_action_selected(action_name: String, player: Node) -> void:
	print(player.name, " chose: ", action_name)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_down"):
		MoveCharacter(true);
	if Input.is_action_just_pressed("ui_up") :
		MoveCharacter(false);
	pass

func MoveCharacter(add:bool):
	current_selected_character.unselect();
	if add:
		current_item+=1;
		if current_item > playable_Character.size()-1:
			current_item=0;
	else:
		current_item-=1;
		if current_item < 0 :
			current_item = playable_Character.size()-1;
		
	selectCharacter(playable_Character[current_item]);
	pass;

func selectCharacter(character:Node2D) -> void:
	current_selected_character = character;
	character.its_selected();
	pass;
	
func _on_child_action_requested(action_name: String) -> void:
	print("Handling from battle scene: ", action_name)
