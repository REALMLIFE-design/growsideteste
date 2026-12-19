class_name CaixaDaVendedoraDaEsquina
extends RefCounted

## Fatia 2199: a caixa da vendedora da esquina guardava o troco do dia e cada visita rendia prata

const PRECO_CAIXAVEND := 5446
const GORJETA_CAIXAVEND := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXAVEND)
	comprada = true

static func gorjeta_caixavend() -> int:
	return GORJETA_CAIXAVEND if comprada else 0
