class_name BandejinhaDeTrocoDoPonto
extends RefCounted

## Fatia 2782: a bandejinha de troco do ponto tilintava com as moedas do dia e a visita que recebia o troco na bandejinha ouvia o cantar da moeda na lata e cada visita rendia prata

const PRECO_BANDEJINHA := 7195
const GORJETA_BANDEJINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEJINHA)
	comprada = true

static func gorjeta_bandejinha() -> int:
	return GORJETA_BANDEJINHA if comprada else 0
