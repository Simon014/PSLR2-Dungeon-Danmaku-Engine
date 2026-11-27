extends Control

func _process(delta: float) -> void:
	$RichTextLabel.text = str(round(corePlayerVars.Health))
