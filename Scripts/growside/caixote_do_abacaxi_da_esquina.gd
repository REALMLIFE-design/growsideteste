class_name CaixoteDoAbacaxiDaEsquina
extends RefCounted

## Fatia 3159: o caixote do abacaxi da esquina ergueu a coroa doce da fruta acima da banca da manha e a visita que comprou do caixote do abacaxi levou o pedaço fatiado de brinde e cada visita rendia prata

const PRECO_CAIXOTEABACAXI := 8326
const GORJETA_CAIXOTEABACAXI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTEABACAXI)
	comprada = true

static func gorjeta_caixoteabacaxi() -> int:
	return GORJETA_CAIXOTEABACAXI if comprada else 0
