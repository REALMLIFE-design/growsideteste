class_name PaninhoDoBarrilDoAdego
extends RefCounted

## Fatia 3120: o paninho do barril do adego de trapo torcido enxugou o torneira do barril antes da dose e a visita que puxou o paninho do barril serviu a bebida sem escorrer e cada visita rendia prata

const PRECO_PANINHOBARRIL := 8209
const GORJETA_PANINHOBARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANINHOBARRIL)
	comprada = true

static func gorjeta_paninhobarril() -> int:
	return GORJETA_PANINHOBARRIL if comprada else 0
