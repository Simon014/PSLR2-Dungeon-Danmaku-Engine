extends CharacterBody2D

var movementvector
var frametime
var isdead
@export var Stats: EntityStats
@export var attack: AttackSet
#combat info
var defence = 10
var atk = 10
var health = 100
var atkspeed = 100
var Maxhealth = 100


var PoisonRemaining = 0
var SlowRemaining = 0
var DefLowerRemaining = 0
var AtkLowerRemaining = 0

	#this function will load current dungeon variables in RAM. for now it does nothing.
func _ready() -> void:
	var defence = Stats.defence
	var atk = Stats.atkDamage
	var health = Stats.Health
	var Maxhealth = health
	var atkspeed = Stats.atkSpeed
	if Stats.DirectionFunction != null:
		var speed = Stats.Speed

	
func _on_atkcd_timeout() -> void:
	$AttackExecutorManager.ExecuteNewAttack(attack.Set)
	pass # Replace with function body.d
		
func _process(delta: float) -> void:
	frametime = delta

func _on_tick_timeout() -> void:
	if (health < 0):
		isdead = true
		health = 0
		PoisonRemaining = 0
		queue_free()
	else:
		if (health < Maxhealth):
			health += coreGlobalConst.passiveheal * frametime
		else:
			health = Maxhealth #clamp to max health
	if (PoisonRemaining > 0):
		PoisonRemaining -= 1
		health -= coreGlobalConst.poisonpower * frametime

			
	if (SlowRemaining > 0):
		SlowRemaining -= 1
		
	if (AtkLowerRemaining > 0):
		AtkLowerRemaining -= 1
		atk = attack * coreGlobalConst.lowatk
	else:
		atk = attack
		
	if (DefLowerRemaining > 0):
		DefLowerRemaining -= 1
		defence = defence * coreGlobalConst.lowdef
	else:
		defence = defence
	pass # Replace with function body.
