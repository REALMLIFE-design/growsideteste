class_name CoadorDoCaldoDoBar
extends RefCounted

## Fatia 3253: coador de pano velho que passa o caldo do tio gota a gota

const PRECO_COADORCALDO := 8608
const GORJETA_COADORCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADORCALDO)
	comprada = true

static func gorjeta_coadorcaldo() -> int:
	return GORJETA_COADORCALDO if comprada else 0
