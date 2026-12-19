class_name RolhaDoBarrilDoAdego
extends RefCounted

## Fatia 3135: a rolha do barril do adego de madeira torneada fechou a boca do barril na madrugada do domingo e a visita que encaixou a rolha do barril guardou a bebida fresca pra segunda e cada visita rendia prata

const PRECO_ROLHABARRIL := 8254
const GORJETA_ROLHABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLHABARRIL)
	comprada = true

static func gorjeta_rolhabarril() -> int:
	return GORJETA_ROLHABARRIL if comprada else 0
