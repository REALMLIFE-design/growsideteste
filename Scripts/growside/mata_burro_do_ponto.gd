class_name MataBurroDoPonto
extends RefCounted

const PRECO_MATA_BURRO := 1927
const GORJETA_MATA_BURRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MATA_BURRO)
	comprada = true

static func gorjeta_mata_burro() -> int:
	return GORJETA_MATA_BURRO if comprada else 0
