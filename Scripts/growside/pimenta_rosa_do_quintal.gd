class_name PimentaRosaDoQuintal
extends RefCounted

const PRECO_PIMENTA_ROSA := 2407
const GORJETA_PIMENTA_ROSA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIMENTA_ROSA)
	comprada = true

static func gorjeta_quintal() -> int:
	return GORJETA_PIMENTA_ROSA if comprada else 0
