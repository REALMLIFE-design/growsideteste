class_name EstufaDeBonsaiDoQuintal
extends RefCounted

## Fatia 2436: A mini estufa no canto do quintal, com tres bonsai que o vovo podava com lupa e tesoura de unha, heranca intacta.

const PRECO_estbonsai := 6157
const GORJETA_estbonsai := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_estbonsai)
	comprada = true

static func gorjeta_estbonsai() -> int:
	return GORJETA_estbonsai if comprada else 0
