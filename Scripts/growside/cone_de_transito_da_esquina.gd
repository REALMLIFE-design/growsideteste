class_name ConeDeTransitoDaEsquina
extends RefCounted

## Fatia 2284: cone de transito que guardava o buraco da rua e cada visita rendia prata

const PRECO_CONE := 5701
const GORJETA_CONE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CONE)
	comprada = true

static func gorjeta_cone() -> int:
	return GORJETA_CONE if comprada else 0
