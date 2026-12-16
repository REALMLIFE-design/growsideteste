class_name JaneleiraDoSeguro
extends RefCounted

const PRECO_JANELEIRA := 1675
const GORJETA_JANELEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JANELEIRA)
	comprada = true

static func gorjeta_janeleira() -> int:
	return GORJETA_JANELEIRA if comprada else 0
