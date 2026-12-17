class_name EscadinhaDaPlaca
extends RefCounted

const PRECO_ESCADINHA := 2347
const GORJETA_ESCADINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESCADINHA)
	comprada = true

static func gorjeta_escadinha() -> int:
	return GORJETA_ESCADINHA if comprada else 0
