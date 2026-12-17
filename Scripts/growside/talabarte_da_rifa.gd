class_name TalabarteDaRifa
extends RefCounted

const PRECO_TALABARTE := 1804
const GORJETA_TALABARTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TALABARTE)
	comprada = true

static func gorjeta_talabarte() -> int:
	return GORJETA_TALABARTE if comprada else 0
