class_name LataDeLeiteDoPonto
extends RefCounted

## Fatia 2082: a lata de leite do ponto segurou o troco da feira com a tampa estufada de sempre e a visita que ouviu a moeda na lata de leite do ponto e cada visita rendia prata

const PRECO_LATALEITE := 5095
const GORJETA_LATALEITE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LATALEITE)
	comprada = true

static func gorjeta_lataleite() -> int:
	return GORJETA_LATALEITE if comprada else 0
