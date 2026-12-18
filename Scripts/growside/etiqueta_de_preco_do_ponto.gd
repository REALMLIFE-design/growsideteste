class_name EtiquetaDePrecoDoPonto
extends RefCounted

## Fatia 2102: a etiqueta de preco do ponto fechou a barganha da tarde com o carimbo torto de sempre e a visita que conferiu a etiqueta de preco do ponto e cada visita rendia prata

const PRECO_ETIQPRECO := 5155
const GORJETA_ETIQPRECO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ETIQPRECO)
	comprada = true

static func gorjeta_etiqpreco() -> int:
	return GORJETA_ETIQPRECO if comprada else 0
