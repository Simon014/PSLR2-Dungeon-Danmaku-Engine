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
var MathHandler = Expression.new()


var PoisonRemaining = 0
var SlowRemaining = 0
var DefLowerRemaining = 0
var AtkLowerRemaining = 0

var TimeUntilMove = 0
var movecounter = 0
	#this function will load current dungeon variables in RAM. for now it does nothing.
func _ready() -> void:
	var defence = Stats.defence
	var atk = Stats.atkDamage
	var health = Stats.Health
	var Maxhealth = health
	var atkspeed = Stats.atkSpeed
	if Stats.Sprite == null:
		printerr("WARNING : NO SPRITE PROVIDED. USING FALLBACK !!!")
		$AnimatedSprite2D.sprite_frames = load("res://DDEcore/Entities/enemy/Fallback.tres")
	else:
		$AnimatedSprite2D.sprite_frames = Stats.Sprite
	$AnimatedSprite2D.play()
	if Stats.DirectionFunction != "":
		MathHandler.parse(Stats.DirectionFunction,["x"])
		if MathHandler.get_error_text() != "":
			print("Direction function invalid : " + MathHandler.get_error_text())

	
func _on_atkcd_timeout() -> void:
	$AttackExecutorManager.ExecuteNewAttack(attack.Set)
	pass # Replace with function body.d
		
func _process(delta: float) -> void:
	frametime = delta
	velocity -= 0.01 * velocity
	move_and_slide()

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
	#Movement
	TimeUntilMove += 1
	
	if TimeUntilMove >= Stats.TimeInterval and ($AttackExecutorManager.isactive == false or Stats.canAttackWhileMoving):
		TimeUntilMove = 0
		if Stats.DirectionFunction != "":
			velocity = Vector2.from_angle(deg_to_rad(MathHandler.execute([movecounter]))).normalized() * Stats.Speed
			movecounter += 1
	#MY BAD, THAT ACTUALLY HANDLES PATHING AND DAMAGE. ONO.
	for i in $DetectionArea.get_overlapping_bodies():
		movementvector = Vector2.ZERO
		if (i.friendly == true):
			if (i.name.contains("Bullet")):
				if position.distance_to(i.position) < 10:
					i.queue_free()
					if (not isdead):
						health -= i.damage	* (100-defence)/100
			if (i.name.contains("Effect")):
				if (not isdead):
					if (position.distance_to(i.position) < i.effectRadius):
						if (i.effect == "poison"):
							PoisonRemaining = i.effectDuration
						if (i.effect == "speed down"):
							SlowRemaining = i.effectDuration
						if (i.effect == "lower defence"):
							DefLowerRemaining = i.effectDuration
						if (i.effect == "lower attack"):
							AtkLowerRemaining = i.effectDuration
				movementvector -= position.direction_to(i.position) * 0.1/position.distance_to(i.position)
			if (i.name.contains("Bomb")):
				if position.distance_to(i.position) < i.explosionRadius * 0.95 and i.iexploded() == false:
					i.queue_free()
					if (not isdead):
						health -= i.damage * i.explosionDamage	* (100-defence)/100
				elif position.distance_to(i.position) < 10:
					i.queue_free()
					if (not isdead):
						health -= i.damage	* (100-defence)/100
			if (i.name.contains("lazer")):
				var distToLazer = position.distance_to(i.position)*(asin(i.position.direction_to(position).angle() - i.direction.angle()))
				if ((abs(distToLazer) < i.width * 20) and i.isactive()):
					if (not isdead):
						health -= i.damage * frametime	* (100-defence)/100
			else:
				
				pass
	pass # Replace with function body.
