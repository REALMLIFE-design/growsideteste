class_name EspelhoDeBarbeariaDoPonto
extends RefCounted

## Fatia 2302: espelho de barbearia que ostentava o corte e cada visita rendia prata

const PRECO_ESPBARBEARIA := 5755
const GORJETA_ESPBARBEARIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPBARBEARIA)
	comprada = true

static func gorjeta_espbarbearia() -> int:
	return GORJETA_ESPBARBEARIA if comprada else 0
