class_name AroDeRodaDaEsquina
extends RefCounted

## Fatia 2334: aro de roda virou vaso na esquina e cada visita rendia prata

const PRECO_ARODERODA := 5851
const GORJETA_ARODERODA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARODERODA)
	comprada = true

static func gorjeta_aroderoda() -> int:
	return GORJETA_ARODERODA if comprada else 0
