class_name TestemunhaDoSeguro
extends RefCounted

const PRECO_TESTEMUNHA := 2137
const GORJETA_TESTEMUNHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TESTEMUNHA)
	comprada = true

static func gorjeta_testemunha() -> int:
	return GORJETA_TESTEMUNHA if comprada else 0
