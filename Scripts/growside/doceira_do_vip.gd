class_name DoceiraDoVip
extends RefCounted

const PRECO_DOCEIRA := 1759
const GORJETA_DOCEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DOCEIRA)
	comprada = true

static func gorjeta_doceira() -> int:
	return GORJETA_DOCEIRA if comprada else 0
