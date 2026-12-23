extends CanvasLayer
## Post-process simples (vinheta + cor) para dar "cara" de jogo.

func _ready() -> void:
	layer = 100
	var rect := ColorRect.new()
	rect.name = "PostProcessRect"
	rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	rect.color = Color(1, 1, 1, 1)
	var shader := load("res://shaders/post_process.gdshader")
	if shader:
		var mat := ShaderMaterial.new()
		mat.shader = shader
		rect.material = mat
	add_child(rect)
