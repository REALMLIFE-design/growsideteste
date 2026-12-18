class_name BalcãoDeMadeiraDoPonto
extends RefCounted

## Fatia 1482: o balcão de madeira lisa do ponto levava décadas de cotovelo e a visita que apoiava o cotovelo no balcão sentia a madeira gasta de tanto freguês e cada visita rendia prata

const PRECO_balcaomadeira := 3295
const GORJETA_balcaomadeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balcaomadeira)
	comprada = true

static func gorjeta_balcaomadeira() -> int:
	return GORJETA_balcaomadeira if comprada else 0
