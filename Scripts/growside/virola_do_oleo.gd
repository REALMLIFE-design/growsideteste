class_name VirolaDoOleo
extends RefCounted

const PRECO_VIROLA := 2059
const GORJETA_VIROLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VIROLA)
	comprada = true

static func gorjeta_virola() -> int:
	return GORJETA_VIROLA if comprada else 0
