class_name TapecinhaDoVip
extends RefCounted

const PRECO_TAPECINHA := 2470
const GORJETA_TAPECINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAPECINHA)
	comprada = true

static func gorjeta_vip() -> int:
	return GORJETA_TAPECINHA if comprada else 0
