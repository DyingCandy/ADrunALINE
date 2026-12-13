extends Camera2D

@export var offsetAmt : int = 100

@export var shakeAmt = 0
@export var shakeSpeed = 40.0
@export var shakeDecay = 32.0
var shakeT = 0


func _ready() -> void:
	pass 



func _process(delta: float) -> void:
	var mousePos = get_viewport().get_mouse_position()
	var viewportSize = get_viewport_rect().size
	var targetPos = (((mousePos/viewportSize).normalized() - Vector2(.5, .5)) * 2)
	offset = lerp(offset, targetPos * offsetAmt, delta * 4)
	offset.x = lerp(offset.x, (sin(shakeT) * shakeAmt), delta * 8)
	shakeAmt = move_toward(shakeAmt,0, delta * shakeDecay)
	shakeT = wrapf(shakeT + (delta  * shakeSpeed) , 0, 2 * PI)
