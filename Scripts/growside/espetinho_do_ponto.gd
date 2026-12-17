class_name EspetinhoDoPonto
extends RefCounted

const PRECO_ESPETINHO := 2404
const GORJETA_ESPETINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPETINHO)
	comprada = true

static func gorjeta_ponto() -> int:
	return GORJETA_ESPETINHO if comprada else 0
