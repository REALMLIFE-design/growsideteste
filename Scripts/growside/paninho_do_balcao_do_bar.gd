class_name PaninhoDoBalcaoDoBar
extends RefCounted

## Fatia 2863: o paninho do balcao do bar enxugava o respingo do chope do turno da noite e a visita que esbarrava no copo do balcao recebia o paninho na hora do dono do bar e cada visita rendia prata

const PRECO_PANOBALCAO := 7438
const GORJETA_PANOBALCAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANOBALCAO)
	comprada = true

static func gorjeta_panobalcao() -> int:
	return GORJETA_PANOBALCAO if comprada else 0
