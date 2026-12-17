class_name PeruinhaDaRifa
extends RefCounted

const PRECO_PERUINHA := 2257
const GORJETA_PERUINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PERUINHA)
	comprada = true

static func gorjeta_peruinha() -> int:
	return GORJETA_PERUINHA if comprada else 0
