class_name GoiabinheiraDaSede
extends RefCounted

const PRECO_GOIABINHEIRA := 2299
const GORJETA_GOIABINHEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GOIABINHEIRA)
	comprada = true

static func gorjeta_goiabinheira() -> int:
	return GORJETA_GOIABINHEIRA if comprada else 0
