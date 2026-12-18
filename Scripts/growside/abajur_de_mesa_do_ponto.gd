class_name AbajurDeMesaDoPonto
extends RefCounted

## Fatia 2342: abajur de mesa dava luz amarela e cada visita rendia prata

const PRECO_ABAJURMESA := 5875
const GORJETA_ABAJURMESA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ABAJURMESA)
	comprada = true

static func gorjeta_abajurmesa() -> int:
	return GORJETA_ABAJURMESA if comprada else 0
