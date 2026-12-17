class_name RolamentoDoEventos
extends RefCounted

const PRECO_ROLAMENTO := 1564
const GORJETA_ROLAMENTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLAMENTO)
	comprada = true

static func gorjeta_rolamento() -> int:
	return GORJETA_ROLAMENTO if comprada else 0
