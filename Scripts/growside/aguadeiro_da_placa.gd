class_name AguadeiroDaPlaca
extends RefCounted

const PRECO_AGADEIRO := 2458
const GORJETA_AGADEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AGADEIRO)
	comprada = true

static func gorjeta_placa() -> int:
	return GORJETA_AGADEIRO if comprada else 0
