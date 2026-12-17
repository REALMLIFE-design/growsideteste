class_name DoutorDoSeguro
extends RefCounted

const PRECO_DOUTOR := 1753
const GORJETA_DOUTOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DOUTOR)
	comprada = true

static func gorjeta_doutor() -> int:
	return GORJETA_DOUTOR if comprada else 0
