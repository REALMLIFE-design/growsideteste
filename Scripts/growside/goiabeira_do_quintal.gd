class_name GoiabeiraDoQuintal
extends RefCounted

const PRECO_GOIABEIRA := 2083
const GORJETA_GOIABEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GOIABEIRA)
	comprada = true

static func gorjeta_goiabeira() -> int:
	return GORJETA_GOIABEIRA if comprada else 0
