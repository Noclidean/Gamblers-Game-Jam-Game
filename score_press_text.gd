extends Control


# Called when the node enters the scene tree for the first time.
func SetTextInfo(text: String):
	$ScoreLevelText.text = text
	if text == "MISS":
		Signals.Miss.emit()
