class_name CaixinhaDeZincoDoChefao
extends RefCounted

const PRECO_CAIXINHA_DE_ZINCO := 2479
const GORJETA_CAIXINHA_DE_ZINCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXINHA_DE_ZINCO)
	comprada = true

static func gorjeta_chefao() -> int:
	return GORJETA_CAIXINHA_DE_ZINCO if comprada else 0
