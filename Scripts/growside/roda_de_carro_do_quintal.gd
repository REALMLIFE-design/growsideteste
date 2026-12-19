class_name RodaDeCarroDoQuintal
extends RefCounted

## Fatia 2271: roda de carro encostada que virou balanco e cada visita rendia prata

const PRECO_RODACARRO := 5662
const GORJETA_RODACARRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RODACARRO)
	comprada = true

static func gorjeta_rodacarro() -> int:
	return GORJETA_RODACARRO if comprada else 0
