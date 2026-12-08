extends Node2D

@export var DungeonData : DungeonStats

var EnemySpawnPoints: Array[Vector2]
var ItemSpawnPoints: Array[Vector2]
var PlayerSpawn: Vector2
var PartnerSpawn: Vector2

#Validation variables
var hasPlayerSpawn = false
var hasPartnerSpawn = false

func _ready() -> void:
	#validation of required spawn points. once checked, it will be freed up.
	for i in get_children():
		if i.name.contains("Spawnpoint"):
			if i.SpawnType == "Player" and hasPlayerSpawn == false:
				PlayerSpawn = i.position
				hasPlayerSpawn = true
				i.queue_free()
			elif i.SpawnType == "Partner" and hasPartnerSpawn == false:
				PartnerSpawn = i.position
				hasPartnerSpawn = true
				i.queue_free()
			elif i.SpawnType == "Enemy":
				EnemySpawnPoints.append(i.position)
				i.queue_free()
		if i.name.contains("ItemSpawn"):
			ItemSpawnPoints.append(i.position)
			i.queue_free()
			
	if len(EnemySpawnPoints) < 1 or not hasPlayerSpawn or not hasPartnerSpawn:
		printerr("This level is not valid. Make sure you have at least one player spawnpoint, one partner spawnpoint and at least 1 enemy spawn point.")
		get_tree().quit()
	else:
		print("Entity spawns valid.")
	print(ItemSpawnPoints)
	print(EnemySpawnPoints)
	print(PlayerSpawn)
	print(PartnerSpawn)
