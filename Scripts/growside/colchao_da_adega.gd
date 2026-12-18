class_name ColchaoDaAdega
extends RefCounted

## Fatia 2225: o colchao da adega descansou o estoque no porao e cada visita rendia prata

const PRECO_COLCHAOD := 5524
const GORJETA_COLCHAOD := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLCHAOD)
	comprada = true

static func gorjeta_colchaod() -> int:
	return GORJETA_COLCHAOD if comprada else 0
