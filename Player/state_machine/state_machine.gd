extends StateMachine
class_name PlayerStateMachine

## StateMachine de Player


var is_attacking: bool = false
var request_next_normal_attack: bool = false
var request_next_heavy_attack: bool = false
var normal_attack_index: int = 0
var heavy_attack_index: int = 0

## Pos de origen de proyectiles
@onready var muzzle: Node3D = owner.get_node('Muzzle')
@onready var player: Player = owner

# shield component
@onready var shield: Node3D = player.get_node('ShieldComponent')

# power stances
enum SHIELD_STATE {
	normal,
	overcharge
}
var shield_state = SHIELD_STATE.normal


func _ready() -> void:
	super._ready()
	# _add_attakcs_states_to_states_dic()

	# shield.connect('shield_fully_charged', _on_shield_fully_charged)


func _process(_delta: float) -> void:
	super._process(_delta)

	state_label()

## deprecated
# func _add_attakcs_states_to_states_dic() -> void:
# 	## Nodo solo usado para organizar
# 	var normal_attacks_states_node: Node = get_node('NormalAttacksStates')
# 	var heavy_attacks_states_node: Node = get_node('HeavyAttacksStates')

# 	for child in normal_attacks_states_node.get_children():
# 		if child is NormalAttackState:
# 			child.sm = self
# 			child.change_state_to.connect(on_state_change)

# 			states[child.name.to_lower()] = child

# 	for child in heavy_attacks_states_node.get_children():
# 		if child is HeavyAttackState:
# 			child.sm = self
# 			child.change_state_to.connect(on_state_change)

# 			states[child.name.to_lower()] = child


func reset_attack_index() -> void:
	normal_attack_index = 0
	heavy_attack_index = 0


# DEBUG ------------------------------------------------------
func state_label() -> void:
	var label: Label = %StateLabel
	var fps = Engine.get_frames_per_second()
	if Input.is_action_just_pressed('debug'):
		label.visible = !label.visible

	#DEBUG
	label.text = str(
		'--STATE MACHINE-- \n',
		'State: ', current_state.name.to_upper(), '\n',
		'normal attack index(numero de proximo ataque): ', normal_attack_index, '\n',
		'heavy attack index: ', heavy_attack_index, '\n',
		'FPS: ', fps
		)


func combo_label(string: String) -> void:
	var label: Label = %ComboLabel
	var array = []
	array.append(string)
	if Input.is_action_just_pressed('debug'):
		label.visible = !label.visible

	label.text = str(
		'ATTACK STRING \n',
		array
	)


# func _on_shield_fully_charged() -> void:
# 	shield_state = SHIELD_STATE.overcharge