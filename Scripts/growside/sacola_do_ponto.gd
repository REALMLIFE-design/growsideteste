class_name SacolaDoPonto
extends RefCounted

## Fatia 1657: a sacola do ponto embrulhava a compra da semana no papel do anúncio e a visita que levava a sacola do ponto saia com o pedido inteiro na mão e cada visita rendia prata

const PRECO_sacola := 3820
const GORJETA_sacola := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sacola)
	comprada = true

static func gorjeta_sacola() -> int:
	return GORJETA_sacola if comprada else 0
