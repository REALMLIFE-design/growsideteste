class_name PipetaDoOleo
extends RefCounted

const PRECO_PIPETA := 1672
const GORJETA_PIPETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIPETA)
	comprada = true

static func gorjeta_pipeta() -> int:
	return GORJETA_PIPETA if comprada else 0
