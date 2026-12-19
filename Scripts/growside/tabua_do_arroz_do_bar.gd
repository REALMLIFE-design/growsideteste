class_name TabuaDoArrozDoBar
extends RefCounted

## Fatia 3018: a tabua do arroz do bar de madeira clara servia o arroz de panela no balcão do meio dia e a visita que serviu na tabua do arroz montou o prato na ordem certa da casa e cada visita rendia prata

const PRECO_TABUAARROZ := 7903
const GORJETA_TABUAARROZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TABUAARROZ)
	comprada = true

static func gorjeta_tabuaarroz() -> int:
	return GORJETA_TABUAARROZ if comprada else 0
