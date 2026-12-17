class_name CunhinhaDaAdega
extends RefCounted

const PRECO_CUNHINHA := 2344
const GORJETA_CUNHINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUNHINHA)
	comprada = true

static func gorjeta_cunhinha() -> int:
	return GORJETA_CUNHINHA if comprada else 0
