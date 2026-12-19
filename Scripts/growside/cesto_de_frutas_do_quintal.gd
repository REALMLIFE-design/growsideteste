class_name CestoDeFrutasDoQuintal
extends RefCounted

## Fatia 3548: Cesto de frutas, o cesto de frutas no quintal guardava as frutas da horta e enchia a mesa de cor.

const PRECO_FRUTAS := 9211
const GORJETA_FRUTAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FRUTAS)
	comprada = true

static func gorjeta_frutas() -> int:
	return GORJETA_FRUTAS if comprada else 0
