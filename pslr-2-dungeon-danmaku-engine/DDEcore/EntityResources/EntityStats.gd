extends Resource
class_name EntityStats

@export var defence = 0
@export var atkDamage = 10
@export var Health = 100
@export var atkSpeed = 100

@export_group("Movement Customisation")
@export var DirectionFunction: String #leave blank for no movement.
@export var Speed = 100
@export var TimeInterval : float = 10
@export var canAttackWhileMoving = false

@export_group("Visual Customisations")
@export var Sprite: SpriteFrames
