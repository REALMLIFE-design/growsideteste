class_name DespensaDaAdega
extends RefCounted

const PRECO_DESPENSA := 1666
const GORJETA_DESPENSA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DESPENSA)
	comprada = true

static func gorjeta_despensa() -> int:
	return GORJETA_DESPENSA if comprada else 0
