class_name CanteiroDeFlorDoQuintal
extends RefCounted

## Fatia 1446: o canteiro de flor na beira do quintal florava o ano todo e a visita que sentava no canteiro levava uma flor espetada no cabelo pra casa e cada visita rendia prata

const PRECO_canteiroflor := 3187
const GORJETA_canteiroflor := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canteiroflor)
	comprada = true

static func gorjeta_canteiroflor() -> int:
	return GORJETA_canteiroflor if comprada else 0
