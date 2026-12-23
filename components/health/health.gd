extends Node
class_name Health


signal health_changed(current:int, maximum:int)
signal died

@onready var max_health:int = owner.max_health
var current_health:int = 0

func _ready() -> void:
    current_health = max_health
    health_changed.emit(current_health, max_health)

    died.connect(_on_died)


func take_damage(ammount:int)->void:
    current_health = maxi(current_health - ammount, 0)

    health_changed.emit(current_health, max_health)

    print('take damage: current health: ', current_health)
    if current_health <= 0:
        died.emit()


func _on_died()->void:
    print(owner.name, ' died')