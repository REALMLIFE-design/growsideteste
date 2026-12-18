class_name VaralzinhoDoAdego
extends RefCounted

## Fatia 2865: o varalzinho do adego no fundo da varanda secava o paninho da mesa e a visita que estendia o paninho no varalzinho do adego voltava com a roupa do sol e cada visita rendia prata

const PRECO_VARALZINHO := 7444
const GORJETA_VARALZINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARALZINHO)
	comprada = true

static func gorjeta_varalzinho() -> int:
	return GORJETA_VARALZINHO if comprada else 0
