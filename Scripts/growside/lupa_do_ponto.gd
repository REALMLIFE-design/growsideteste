class_name LupaDoPonto
extends RefCounted

## Fatia 2157: a lupa do ponto ampliava o preço da tabuleta da banca de sempre e cada visita rendia prata

const PRECO_LUPAPONTO := 5320
const GORJETA_LUPAPONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUPAPONTO)
	comprada = true

static func gorjeta_lupaponto() -> int:
	return GORJETA_LUPAPONTO if comprada else 0
