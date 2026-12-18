class_name CepoDeCarneDoBar
extends RefCounted

## Fatia 2303: cepo de carne que marcava o bife do dia e cada visita rendia prata

const PRECO_CEPO := 5758
const GORJETA_CEPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CEPO)
	comprada = true

static func gorjeta_cepo() -> int:
	return GORJETA_CEPO if comprada else 0
