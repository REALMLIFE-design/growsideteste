class_name BanquinhoDaEsquina
extends RefCounted

## Fatia 2264: banquinho da esquina de quem chegou antes e cada visita rendia prata

const PRECO_BANQUINHO := 5641
const GORJETA_BANQUINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANQUINHO)
	comprada = true

static func gorjeta_banquinho() -> int:
	return GORJETA_BANQUINHO if comprada else 0
