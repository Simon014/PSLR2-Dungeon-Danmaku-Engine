extends Control

func _process(delta: float) -> void:
	$RichTextLabel.text = str(round(corePlayerVars.Health))
	$Partnerhp.text = str(round(corePartnerVars.Health))
