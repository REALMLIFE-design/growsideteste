class_name VentoNaPlantation
extends RefCounted

## Fatia 1230: o vento que passava na plantation fazia o trigo dancar
## em ondas e a visita parava pra ver as ondas verdes correndo o campo
## ate a cerca e cada onda rendia prata.
## Padrao visual (qualidade maxima): shader de vegetacao com vento —
## o trigo/mato do jogo balanca com TIME no vertex, custo zero por frame.

const PRECO_PLANTACAO := 2551
const GORJETA_PLANTACAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PLANTACAO)
	comprada = true

static func gorjeta_plantacao() -> int:
	return GORJETA_PLANTACAO if comprada else 0

static func vento_forca() -> float:
	return 0.6 if comprada else 0.0

static func vento_frequencia() -> float:
	return 1.2 if comprada else 0.0

static func aplicar_no_material(mat: ShaderMaterial) -> void:
	if mat == null:
		return
	mat.set_shader_parameter("vento_forca", vento_forca())
	mat.set_shader_parameter("vento_frequencia", vento_frequencia())
