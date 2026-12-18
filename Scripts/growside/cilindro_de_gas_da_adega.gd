class_name CilindroDeGasDaAdega
extends RefCounted

## Fatia 2120: o cilindro de gas da adega cobriu a cozinha do mês com a careca de sempre e o fregues que trocou o cilindro de gas da adega e cada visita rendia prata

const PRECO_CILGAS := 5209
const GORJETA_CILGAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CILGAS)
	comprada = true

static func gorjeta_cilgas() -> int:
	return GORJETA_CILGAS if comprada else 0
