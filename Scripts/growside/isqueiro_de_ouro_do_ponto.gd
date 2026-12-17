class_name IsqueiroDeOuroDoPonto
extends RefCounted

const PRECO_ISQUEIRO_DE_OURO := 2332
const GORJETA_ISQUEIRO_DE_OURO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ISQUEIRO_DE_OURO)
	comprada = true

static func gorjeta_isqueiro_de_ouro() -> int:
	return GORJETA_ISQUEIRO_DE_OURO if comprada else 0
