class_name GarrafaDePingaDaAdega
extends RefCounted

## Fatia 1410: a garrafa de cachaça artesanal no balcão da adega era a medalha da casa e o fregues que brindava o dedinho curtia a prova do sítio do compadre e cada visita rendia prata

const PRECO_PINGA := 3079
const GORJETA_PINGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PINGA)
	comprada = true

static func gorjeta_pinga() -> int:
	return GORJETA_PINGA if comprada else 0
