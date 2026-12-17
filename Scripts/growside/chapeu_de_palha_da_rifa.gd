class_name ChapeuDePalhaDaRifa
extends RefCounted

const PRECO_CHAPEU_DE_PALHA := 2515
const GORJETA_CHAPEU_DE_PALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHAPEU_DE_PALHA)
	comprada = true

static func gorjeta_rifa() -> int:
	return GORJETA_CHAPEU_DE_PALHA if comprada else 0
