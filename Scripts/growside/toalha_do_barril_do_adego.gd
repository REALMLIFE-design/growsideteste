class_name ToalhaDoBarrilDoAdego
extends RefCounted

## Fatia 3115: a toalha do barril do adego de pano cru cobria a tampa do barril contra o poeira da rua e a visita que ajeitou a toalha do barril manteve a bebida limpa da casa e cada visita rendia prata

const PRECO_TOALHABARRIL := 8194
const GORJETA_TOALHABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOALHABARRIL)
	comprada = true

static func gorjeta_toalhabarril() -> int:
	return GORJETA_TOALHABARRIL if comprada else 0
