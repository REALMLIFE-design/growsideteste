class_name TapeteDaEntradaDoPonto
extends RefCounted

## Fatia 2742: o tapete da entrada do ponto era saco de estopa costurado pela dona do ponto e a visita que limpava o sapato antes de subir levava a bencao da porteira e cada visita rendia prata

const PRECO_TAPETE := 7075
const GORJETA_TAPETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAPETE)
	comprada = true

static func gorjeta_tapete() -> int:
	return GORJETA_TAPETE if comprada else 0
