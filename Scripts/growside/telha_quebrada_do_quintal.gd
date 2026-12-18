class_name TelhaQuebradaDoQuintal
extends RefCounted

## Fatia 2281: telha quebrada que virou bebedouro de passarinho e cada visita rendia prata

const PRECO_TELHA := 5692
const GORJETA_TELHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TELHA)
	comprada = true

static func gorjeta_telha() -> int:
	return GORJETA_TELHA if comprada else 0
