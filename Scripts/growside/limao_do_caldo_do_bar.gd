class_name LimaoDoCaldoDoBar
extends RefCounted

## Fatia 3358: Meia rodela de limao na beirada do prato do caldo do bar, espremida na hora por quem gosta de azedo.

const PRECO_LIMAOCALDO := 8923
const GORJETA_LIMAOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMAOCALDO)
	comprada = true

static func gorjeta_limaocaldo() -> int:
	return GORJETA_LIMAOCALDO if comprada else 0
