class_name JarrinhaDaRifa
extends RefCounted

const PRECO_JARRINHA := 1606
const GORJETA_JARRINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JARRINHA)
	comprada = true

static func gorjeta_jarrinha() -> int:
	return GORJETA_JARRINHA if comprada else 0
