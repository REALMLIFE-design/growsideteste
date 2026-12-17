class_name AcucarMascavoDoEventos
extends RefCounted

const PRECO_ACUCAR_MASCAVO := 2512
const GORJETA_ACUCAR_MASCAVO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ACUCAR_MASCAVO)
	comprada = true

static func gorjeta_eventos() -> int:
	return GORJETA_ACUCAR_MASCAVO if comprada else 0
