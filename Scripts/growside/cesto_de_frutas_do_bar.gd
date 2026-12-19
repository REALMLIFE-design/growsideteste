class_name CestoDeFrutasDoBar
extends RefCounted

## Fatia 3558: Cesto de frutas, o cesto de frutas no bar guardava as frutas da roda e enchia a mesa de cor.

const PRECO_FRUTAS := 9221
const GORJETA_FRUTAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FRUTAS)
	comprada = true

static func gorjeta_frutas() -> int:
	return GORJETA_FRUTAS if comprada else 0
