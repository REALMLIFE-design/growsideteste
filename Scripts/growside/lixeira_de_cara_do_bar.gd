class_name LixeiraDeCaraDoBar
extends RefCounted

## Fatia 2593: tonel pintado de careta pra recolher lixo do bar

const PRECO_LIXEIRACARA := 6628
const GORJETA_LIXEIRACARA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIXEIRACARA)
	comprada = true

static func gorjeta_lixeiracara() -> int:
	return GORJETA_LIXEIRACARA if comprada else 0
