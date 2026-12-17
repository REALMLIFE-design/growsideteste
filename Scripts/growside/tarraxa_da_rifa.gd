class_name TarraxaDaRifa
extends RefCounted

const PRECO_TARRAXA := 2188
const GORJETA_TARRAXA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TARRAXA)
	comprada = true

static func gorjeta_tarraxa() -> int:
	return GORJETA_TARRAXA if comprada else 0
